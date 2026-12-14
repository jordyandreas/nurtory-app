import 'dart:async';

import 'package:drift/native.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/sync/outbox_sender.dart';
import 'package:nurtory/core/sync/server_puller.dart';
import 'package:nurtory/core/sync/sync_server.dart';
import 'package:nurtory/core/sync/sync_worker.dart';
import 'package:nurtory/features/feed/data/drift_feed_repository.dart';
import 'package:nurtory/features/feed/data/feed_sync_table.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';

import '../../helpers/fake_sync_server.dart';

void main() {
  late FakeSyncServer server;
  late DriftFeedRepository feeds;
  late SyncWorker worker;

  /// Runs [body] with a clock that only moves when told to.
  void testWithClock(String name, void Function(FakeAsync clock) body) {
    test(name, () {
      fakeAsync((clock) {
        final database = AppDatabase(NativeDatabase.memory());
        server = FakeSyncServer();
        feeds = DriftFeedRepository(
          database,
          userId: 'user-1',
          clock: () => DateTime.utc(2026, 12, 14, 8),
        );
        worker = SyncWorker(
          OutboxSender(
            database,
            server,
            userId: 'user-1',
            tables: [FeedSyncTable(database)],
          ),
          ServerPuller(
            server,
            userId: 'user-1',
            tables: [FeedSyncTable(database)],
          ),
        );
        body(clock);
        unawaited(worker.stop());
        unawaited(database.close());
        clock.flushTimers();
      });
    });
  }

  void save(FakeAsync clock, String id) {
    unawaited(
      feeds.save(
        FeedEntry.bottle(
          id: id,
          loggedAt: LogTime('2026-12-14', '08:00'),
          milk: BottleMilk.formula,
        ),
      ),
    );
    clock.elapse(Duration.zero);
  }

  void start(FakeAsync clock) {
    worker.start();
    clock.elapse(Duration.zero);
  }

  testWithClock('sends what was waiting before the app started', (clock) {
    save(clock, 'a');

    start(clock);

    expect(server.rows.keys, ['a']);
  });

  testWithClock('sends a new change right away, and only once', (clock) {
    start(clock);

    save(clock, 'a');
    save(clock, 'b');
    clock.elapse(const Duration(hours: 1));

    expect(server.sent, ['save a', 'save b']);
  });

  testWithClock('waits longer after each failed try, up to 5 minutes', (clock) {
    server.failure = const ServerUnavailable();
    save(clock, 'a');
    start(clock);
    expect(server.requests, hasLength(1));

    for (final seconds in [2, 4, 8, 16, 32, 64, 128, 256, 300, 300]) {
      final before = server.requests.length;
      clock.elapse(Duration(seconds: seconds - 1));
      expect(server.requests, hasLength(before), reason: '$seconds s');
      clock.elapse(const Duration(seconds: 1));
      expect(server.requests, hasLength(before + 1), reason: '$seconds s');
    }
  });

  testWithClock('sends everything once the connection is back', (clock) {
    server.failure = const ServerUnavailable();
    start(clock);
    save(clock, 'a');
    save(clock, 'b');

    server.failure = null;
    clock.elapse(const Duration(minutes: 5));

    expect(server.rows.keys, ['a', 'b']);
  });

  testWithClock('can be told not to wait', (clock) {
    server.failure = const ServerUnavailable();
    save(clock, 'a');
    start(clock);
    clock.elapse(const Duration(minutes: 10));

    server.failure = null;
    worker.syncNow();
    clock.elapse(Duration.zero);

    expect(server.rows.keys, ['a']);
  });

  testWithClock('does not send two requests at the same time', (clock) {
    var running = 0;
    var mostRunning = 0;
    Future<void> slowRequest() async {
      running++;
      if (running > mostRunning) mostRunning = running;
      await Future<void>.delayed(const Duration(seconds: 5));
      running--;
    }

    start(clock);
    server.duringRequest = slowRequest;
    save(clock, 'a');
    server.duringRequest = slowRequest;
    save(clock, 'b');
    worker.syncNow();
    clock.elapse(const Duration(minutes: 1));

    expect(mostRunning, 1);
    expect(server.sent, ['save a', 'save b']);
  });

  testWithClock('does not keep trying without a session', (clock) {
    server.failure = const SessionEnded();
    save(clock, 'a');
    start(clock);

    clock.elapse(const Duration(hours: 1));

    expect(server.requests, hasLength(1));
  });

  testWithClock('sends nothing after it was stopped', (clock) {
    server.failure = const ServerUnavailable();
    save(clock, 'a');
    start(clock);
    server.requests.clear();

    unawaited(worker.stop());
    worker.syncNow();
    save(clock, 'b');
    clock.elapse(const Duration(hours: 1));

    expect(server.requests, isEmpty);
  });

  Map<String, Object?> webFeed(String id) => {
    'id': id,
    'user_id': 'user-1',
    'logged_date': '2026-12-14',
    'logged_time': '08:00:00',
    'kind': 'formula',
  };

  List<String> savedIds(FakeAsync clock) {
    var ids = <String>[];
    final subscription = feeds.watchAll().listen(
      (entries) => ids = [for (final entry in entries) entry.id],
    );
    clock.elapse(Duration.zero);
    unawaited(subscription.cancel());
    clock.elapse(Duration.zero);
    return ids;
  }

  testWithClock('sends first, then pulls', (clock) {
    server.rows['web'] = webFeed('web');
    save(clock, 'phone');

    start(clock);

    expect(server.requests.take(2), ['save phone', 'fetch after null']);
    expect(savedIds(clock), unorderedEquals(['web', 'phone']));
  });

  testWithClock('pulls at the start and when asked, not on a save', (clock) {
    int pulls() =>
        server.requests.where((name) => name == 'fetch after null').length;
    start(clock);
    final atStart = pulls();
    expect(atStart, isPositive);

    save(clock, 'a');
    expect(pulls(), atStart);

    worker.syncNow();
    clock.elapse(Duration.zero);
    expect(pulls(), atStart + 1);
  });

  testWithClock('tries a failed pull again', (clock) {
    server
      ..rows['web'] = webFeed('web')
      ..failure = const ServerUnavailable();
    start(clock);
    expect(savedIds(clock), isEmpty);

    server.failure = null;
    clock.elapse(const Duration(seconds: 2));

    expect(savedIds(clock), ['web']);
  });

  testWithClock('a feed saved during a pull is kept, then sent', (clock) {
    start(clock);
    server.duringRequest = () =>
        Future<void>.delayed(const Duration(seconds: 5));
    worker.syncNow();
    clock.elapse(const Duration(seconds: 1));

    save(clock, 'a');
    expect(server.sent, isEmpty);

    clock.elapse(const Duration(seconds: 10));
    expect(server.sent, ['save a']);
    expect(savedIds(clock), ['a']);
  });

  test('syncs again when asked during a pull', () async {
    final puller = _ManualPuller();
    final worker = SyncWorker(_ManualSender(isInstant: true), puller)..start();
    addTearDown(worker.stop);
    await pumpEventQueue();
    expect(puller.runs, hasLength(1));

    worker.syncNow();
    puller.runs.single.complete(SyncResult.done);
    await pumpEventQueue();

    expect(puller.runs, hasLength(2));
    puller.runs.last.complete(SyncResult.done);
  });

  test('sends again when a change arrives just as sending ends', () async {
    final sender = _ManualSender();
    final worker = SyncWorker(sender, _ManualPuller(isInstant: true))..start();
    addTearDown(worker.stop);
    await pumpEventQueue();
    sender.newest.add(1);
    await pumpEventQueue();
    expect(sender.runs, hasLength(1));

    sender.runs.single.complete(SyncResult.done);
    await pumpEventQueue();

    expect(sender.runs, hasLength(2));
    sender.runs.last.complete(SyncResult.done);
  });
}

/// Finishes when the test says so.
class _ManualSender implements OutboxSender {
  new({this.isInstant = false});

  final bool isInstant;
  final newest = StreamController<int?>();
  final runs = <Completer<SyncResult>>[];

  @override
  Stream<int?> watchNewest() => newest.stream;

  @override
  Future<SyncResult> sendAll() {
    runs.add(Completer());
    if (isInstant) runs.last.complete(SyncResult.done);
    return runs.last.future;
  }
}

/// Finishes when the test says so.
class _ManualPuller implements ServerPuller {
  new({this.isInstant = false});

  final bool isInstant;
  final runs = <Completer<SyncResult>>[];

  @override
  Future<SyncResult> pullAll() {
    runs.add(Completer());
    if (isInstant) runs.last.complete(SyncResult.done);
    return runs.last.future;
  }
}
