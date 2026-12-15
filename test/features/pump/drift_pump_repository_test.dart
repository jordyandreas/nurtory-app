import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/database/tables.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/pump/data/drift_pump_repository.dart';
import 'package:nurtory/features/pump/data/pump_mapper.dart';
import 'package:nurtory/features/pump/data/pump_sync_table.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';

void main() {
  late AppDatabase database;
  late DateTime now;
  late DriftPumpRepository pumps;

  DriftPumpRepository pumpsOf(String userId) =>
      DriftPumpRepository(database, userId: userId, clock: () => now);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    now = DateTime.utc(2026, 12, 14, 8);
    pumps = pumpsOf('user-1');
  });

  PumpEntry pump(
    String id, {
    String date = '2026-12-14',
    String time = '08:00',
    int amountMl = 90,
  }) => PumpEntry(id: id, loggedAt: LogTime(date, time), amountMl: amountMl);

  Future<List<String>> savedIds() async => [
    for (final entry in await pumps.watchAll().first) entry.id,
  ];

  test('a session comes back as it was saved, 0 ml included', () async {
    await pumps.save(pump('a', amountMl: 0));

    expect(await pumps.watchAll().first, [pump('a', amountMl: 0)]);
  });

  test('the server gets the same columns as from the web', () async {
    await pumps.save(pump('a', time: '07:05', amountMl: 120));
    final row = await database.select(database.pumpLogs).getSingle();

    expect(row.toServer(), {
      'id': 'a',
      'user_id': 'user-1',
      'logged_date': '2026-12-14',
      'logged_time': '07:05:00',
      'amount_ml': 120,
    });
  });

  test('a row from the server keeps its microseconds', () {
    final row = pumpRowFromServer({
      'id': 'a',
      'user_id': 'user-1',
      'logged_date': '2026-12-14',
      'logged_time': '07:05:00',
      'amount_ml': 0,
      'created_at': '2026-12-14T00:05:00.123456+00:00',
    });

    expect(row.toEntry(), pump('a', time: '07:05', amountMl: 0));
    expect(row.createdAt.microsecond, 456);
  });

  group('order', () {
    test('is by date, then by time', () async {
      await pumps.save(pump('old', date: '2026-12-13', time: '23:00'));
      await pumps.save(pump('late', time: '09:00'));
      await pumps.save(pump('early', time: '07:00'));

      expect(await savedIds(), ['late', 'early', 'old']);
    });

    test('in the same minute puts the last saved first', () async {
      await pumps.save(pump('b'));
      now = now.add(const Duration(microseconds: 1));
      await pumps.save(pump('a'));

      expect(await savedIds(), ['a', 'b']);
    });

    test('does not change when a session is edited', () async {
      await pumps.save(pump('first'));
      now = now.add(const Duration(minutes: 1));
      await pumps.save(pump('second'));
      now = now.add(const Duration(minutes: 1));
      await pumps.save(pump('first', amountMl: 120));

      expect(await savedIds(), ['second', 'first']);
    });
  });

  group('outbox', () {
    Future<List<OutboxEntry>> outbox() =>
        database.select(database.outbox).get();

    test('keeps only the latest change, under the server table', () async {
      await pumps.save(pump('a'));
      final first = (await outbox()).single;
      expect(first.logTable, 'pump_logs');
      expect(first.action, OutboxAction.save);

      await pumps.delete('a');
      final second = (await outbox()).single;
      expect(second.sequence, greaterThan(first.sequence));
      expect(second.action, OutboxAction.delete);
    });

    test('a feed and a session with the same id wait apart', () async {
      await pumps.save(pump('a'));
      await database.enqueue(
        database.feedLogs,
        userId: 'user-1',
        logId: 'a',
        action: OutboxAction.save,
      );

      expect(
        {for (final entry in await outbox()) entry.logTable},
        {'pump_logs', 'feed_logs'},
      );
    });

    test('and the session are written together or not at all', () async {
      await pumps.save(pump('kept'));
      await database.customStatement('DROP TABLE outbox');

      await expectLater(pumps.save(pump('new')), throwsA(anything));
      await expectLater(pumps.delete('kept'), throwsA(anything));

      expect(await savedIds(), ['kept']);
    });
  });

  test("two accounts don't see or change each other's sessions", () async {
    final others = pumpsOf('user-2');
    await pumps.save(pump('a'));
    await others.save(pump('a', amountMl: 120));

    await pumps.delete('a');

    expect(await savedIds(), isEmpty);
    expect(await others.watchAll().first, [pump('a', amountMl: 120)]);
  });

  test('the sync table finds a session by its account', () async {
    await pumps.save(pump('a'));
    final table = PumpSyncTable(database);

    expect(table.name, 'pump_logs');
    expect(await table.rowForServer('user-1', 'a'), contains('amount_ml'));
    expect(await table.rowForServer('user-2', 'a'), isNull);
  });
}
