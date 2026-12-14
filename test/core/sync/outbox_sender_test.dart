import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/sync/outbox_sender.dart';
import 'package:nurtory/core/sync/sync_server.dart';
import 'package:nurtory/features/feed/data/drift_feed_repository.dart';
import 'package:nurtory/features/feed/data/feed_sync_table.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';

import '../../helpers/fake_sync_server.dart';

void main() {
  late AppDatabase database;
  late FakeSyncServer server;
  late OutboxSender sender;
  late DriftFeedRepository feeds;

  DriftFeedRepository feedsOf(String userId) => DriftFeedRepository(
    database,
    userId: userId,
    clock: () => DateTime.utc(2026, 12, 14, 8),
  );

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    server = FakeSyncServer();
    sender = OutboxSender(
      database,
      server,
      userId: 'user-1',
      tables: [FeedSyncTable(database)],
    );
    feeds = feedsOf('user-1');
  });

  FeedEntry bottle(String id, {int amountMl = 90}) => FeedEntry.bottle(
    id: id,
    loggedAt: LogTime('2026-12-14', '08:05'),
    milk: BottleMilk.formula,
    amountMl: amountMl,
  );

  Future<List<OutboxEntry>> outbox() => database.select(database.outbox).get();

  test('sends a feed the way the web app does', () async {
    await feeds.save(
      FeedEntry.nursing(
        id: 'a',
        loggedAt: LogTime('2026-12-14', '08:05'),
        side: FeedSide.left,
        minutes: 15,
      ),
    );

    expect(await sender.sendAll(), SyncResult.done);

    expect(server.rows['a'], {
      'id': 'a',
      'user_id': 'user-1',
      'logged_date': '2026-12-14',
      'logged_time': '08:05:00',
      'kind': 'breast',
      'side': 'left',
      'duration_min': 15,
      'amount_ml': null,
    });
    expect(await outbox(), isEmpty);
  });

  test('sends the oldest change first and each feed once', () async {
    await feeds.save(bottle('a'));
    await feeds.save(bottle('b'));
    await feeds.save(bottle('c'));
    await feeds.save(bottle('a', amountMl: 120));
    await feeds.delete('b');

    await sender.sendAll();

    expect(server.requests, ['save c', 'save a', 'delete b']);
    expect(server.rows['a']!['amount_ml'], 120);
  });

  for (final (failure, result) in const [
    (ServerUnavailable(), SyncResult.serverUnavailable),
    (SessionEnded(), SyncResult.sessionEnded),
  ]) {
    test('stops and keeps everything on $result', () async {
      await feeds.save(bottle('a'));
      await feeds.save(bottle('b'));
      server.failure = failure;

      expect(await sender.sendAll(), result);
      expect(server.requests, ['save a']);
      expect(await outbox(), hasLength(2));

      server.failure = null;
      expect(await sender.sendAll(), SyncResult.done);
      expect(server.rows.keys, ['a', 'b']);
    });
  }

  group('a refused change', () {
    setUp(() async {
      server.rejectedIds.add('a');
      await feeds.save(bottle('a'));
      await feeds.save(bottle('b'));
      expect(await sender.sendAll(), SyncResult.done);
    });

    test('does not hold up the others, and keeps its reason', () async {
      expect(server.rows.keys, ['b']);
      final entry = (await outbox()).single;
      expect((entry.logId, entry.rejection), ('a', '23514 refused'));
    });

    test('is not sent again by itself', () async {
      server.requests.clear();

      await sender.sendAll();

      expect(server.requests, isEmpty);
    });

    test('is sent again after it was edited', () async {
      server.rejectedIds.clear();
      await feeds.save(bottle('a', amountMl: 120));

      await sender.sendAll();

      expect(server.rows['a']!['amount_ml'], 120);
      expect(await outbox(), isEmpty);
    });
  });

  group('a feed that changes while it is being sent', () {
    test('is sent again with the new values', () async {
      await feeds.save(bottle('a'));
      server.duringRequest = () => feeds.save(bottle('a', amountMl: 120));

      await sender.sendAll();

      expect(server.requests, ['save a', 'save a']);
      expect(server.rows['a']!['amount_ml'], 120);
    });

    test('is deleted when it was deleted', () async {
      await feeds.save(bottle('a'));
      server.duringRequest = () => feeds.delete('a');

      await sender.sendAll();

      expect(server.rows, isEmpty);
      expect(await outbox(), isEmpty);
    });

    test('is not blamed for the refusal of the old values', () async {
      server.rejectedIds.add('a');
      await feeds.save(bottle('a'));
      server.duringRequest = () async {
        await feeds.save(bottle('a', amountMl: 120));
      };

      await sender.sendAll();

      // The new values got their own try.
      expect(server.requests, ['save a', 'save a']);
    });
  });

  test("leaves another account's changes alone", () async {
    await feedsOf('user-2').save(bottle('a'));

    await sender.sendAll();

    expect(server.requests, isEmpty);
    expect(await outbox(), hasLength(1));
  });
}
