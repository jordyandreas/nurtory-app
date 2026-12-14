import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/sync/outbox_sender.dart';
import 'package:nurtory/core/sync/server_puller.dart';
import 'package:nurtory/core/sync/sync_server.dart';
import 'package:nurtory/features/feed/data/drift_feed_repository.dart';
import 'package:nurtory/features/feed/data/feed_sync_table.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';

import '../../helpers/fake_sync_server.dart';

void main() {
  late AppDatabase database;
  late FakeSyncServer server;
  late ServerPuller puller;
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
    puller = ServerPuller(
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

  /// Puts a feed on the server, as if it was saved in the web app.
  void saveOnWeb(String id, {int amountMl = 90, String userId = 'user-1'}) {
    server.rows[id] = {
      'id': id,
      'user_id': userId,
      'logged_date': '2026-12-14',
      'logged_time': '08:05:00',
      'kind': 'formula',
      'side': null,
      'duration_min': null,
      'amount_ml': amountMl,
    };
  }

  /// Puts feeds on both sides, with nothing left to send.
  Future<void> saveEverywhere(List<String> ids) async {
    ids.forEach(saveOnWeb);
    expect(await puller.pullAll(), SyncResult.done);
    server.requests.clear();
  }

  Future<Map<String, FeedEntry>> saved() async => {
    for (final entry in await feeds.watchAll().first) entry.id: entry,
  };

  test('adds, changes, and deletes what the web app did', () async {
    await saveEverywhere(['changed', 'deleted', 'same']);
    saveOnWeb('added');
    saveOnWeb('changed', amountMl: 120);
    server.rows.remove('deleted');

    expect(await puller.pullAll(), SyncResult.done);

    expect(await saved(), {
      'added': bottle('added'),
      'changed': bottle('changed', amountMl: 120),
      'same': bottle('same'),
    });
  });

  test('reads every kind of feed and keeps the exact saving time', () async {
    server.rows['a'] = {
      'id': 'a',
      'user_id': 'user-1',
      'logged_date': '2026-12-14',
      'logged_time': '23:59:00',
      'kind': 'breast',
      'side': 'both',
      'duration_min': 15,
      'amount_ml': null,
      'created_at': '2026-12-14T15:00:00.123456+07:00',
    };

    await puller.pullAll();

    expect(
      (await saved())['a'],
      FeedEntry.nursing(
        id: 'a',
        loggedAt: LogTime('2026-12-14', '23:59'),
        side: FeedSide.both,
        minutes: 15,
      ),
    );
    final row = await database.select(database.feedLogs).getSingle();
    expect(row.createdAt, DateTime.utc(2026, 12, 14, 8, 0, 0, 123, 456));
  });

  group('pages', () {
    test('are fetched until the last one, however small they are', () async {
      ['a', 'b', 'c', 'd', 'e'].forEach(saveOnWeb);
      server.pageSize = 2;

      await puller.pullAll();

      expect((await saved()).keys, unorderedEquals(['a', 'b', 'c', 'd', 'e']));
    });

    test('do not skip a feed when an earlier one is deleted', () async {
      await saveEverywhere(['a', 'b', 'c', 'd']);
      server.pageSize = 2;
      // After the first page, with a and b, the web app deletes a.
      server.duringRequest = () async {
        server.duringRequest = () async => server.rows.remove('a');
      };

      await puller.pullAll();

      expect((await saved()).keys, containsAll(['b', 'c', 'd']));
    });

    for (final (failure, result) in const [
      (ServerUnavailable(), SyncResult.serverUnavailable),
      (SessionEnded(), SyncResult.sessionEnded),
    ]) {
      test('change nothing when one fails with $result', () async {
        await saveEverywhere(['a', 'b', 'c', 'd']);
        server
          ..rows.remove('a')
          ..pageSize = 2
          ..duringRequest = () async {
            server.duringRequest = () async => server.failure = failure;
          };

        expect(await puller.pullAll(), result);

        expect(server.requests, hasLength(2));
        expect((await saved()).keys, unorderedEquals(['a', 'b', 'c', 'd']));
      });
    }
  });

  group('a change that was not sent yet', () {
    test('survives: a new feed', () async {
      await feeds.save(bottle('new'));

      await puller.pullAll();

      expect((await saved()).keys, ['new']);
    });

    test('survives: an edit', () async {
      await saveEverywhere(['a']);
      await feeds.save(bottle('a', amountMl: 120));

      await puller.pullAll();

      expect(await saved(), {'a': bottle('a', amountMl: 120)});
    });

    test('survives: a deletion', () async {
      await saveEverywhere(['a']);
      await feeds.delete('a');

      await puller.pullAll();

      expect(await saved(), isEmpty);
    });

    test('survives: an edit made while the pages arrive', () async {
      await saveEverywhere(['a']);
      server.duringRequest = () => feeds.save(bottle('a', amountMl: 120));

      await puller.pullAll();

      expect(await saved(), {'a': bottle('a', amountMl: 120)});
    });

    test('survives when the server refused it', () async {
      await saveEverywhere(['a']);
      server.rejectedIds.add('a');
      await feeds.save(bottle('a', amountMl: 120));
      await OutboxSender(
        database,
        server,
        userId: 'user-1',
        tables: [FeedSyncTable(database)],
      ).sendAll();

      await puller.pullAll();

      expect(await saved(), {'a': bottle('a', amountMl: 120)});
    });
  });

  test('never puts anything in the outbox', () async {
    await saveEverywhere(['a', 'b']);
    server.rows.remove('a');

    await puller.pullAll();

    expect(await database.select(database.outbox).get(), isEmpty);
  });

  test('does not wake the screens when nothing changed', () async {
    await saveEverywhere(['a', 'b']);
    var emitted = 0;
    final subscription = feeds.watchAll().listen((_) => emitted++);
    addTearDown(subscription.cancel);
    await pumpEventQueue();
    expect(emitted, 1);

    await puller.pullAll();
    await pumpEventQueue();

    expect(emitted, 1);
  });

  test("leaves another account's feeds alone", () async {
    await saveEverywhere(['a']);
    await feedsOf('user-2').save(bottle('a'));
    await database.delete(database.outbox).go();
    server.rows.remove('a');
    saveOnWeb('theirs', userId: 'user-2');

    await puller.pullAll();

    expect(await saved(), isEmpty);
    expect(await feedsOf('user-2').watchAll().first, [bottle('a')]);
  });
}
