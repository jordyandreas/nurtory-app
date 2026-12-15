import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/database/tables.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/sleep/data/drift_sleep_repository.dart';
import 'package:nurtory/features/sleep/data/sleep_mapper.dart';
import 'package:nurtory/features/sleep/data/sleep_sync_table.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';

void main() {
  late AppDatabase database;
  late DateTime now;
  late DriftSleepRepository sleeps;

  DriftSleepRepository sleepsOf(String userId) =>
      DriftSleepRepository(database, userId: userId, clock: () => now);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    now = DateTime.utc(2026, 12, 14, 8);
    sleeps = sleepsOf('user-1');
  });

  SleepEntry moment(
    String id, {
    SleepKind kind = SleepKind.sleep,
    String date = '2026-12-14',
    String time = '08:00',
  }) => SleepEntry(id: id, loggedAt: LogTime(date, time), kind: kind);

  Future<List<String>> savedIds() async => [
    for (final entry in await sleeps.watchAll().first) entry.id,
  ];

  for (final kind in SleepKind.values) {
    test('a ${kind.name} comes back as it was saved', () async {
      await sleeps.save(moment('a', kind: kind));

      expect(await sleeps.watchAll().first, [moment('a', kind: kind)]);
    });
  }

  test('the server gets the same columns as from the web', () async {
    await sleeps.save(moment('a', kind: SleepKind.wake, time: '23:05'));
    final row = await database.select(database.sleepLogs).getSingle();

    expect(row.toServer(), {
      'id': 'a',
      'user_id': 'user-1',
      'logged_date': '2026-12-14',
      'logged_time': '23:05:00',
      'kind': 'wake',
    });
  });

  test('a kind from a newer version counts as falling asleep', () {
    Map<String, Object?> json(String kind) => {
      'id': 'a',
      'user_id': 'user-1',
      'logged_date': '2026-12-14',
      'logged_time': '07:05:00',
      'kind': kind,
      'created_at': '2026-12-14T00:05:00.123456+00:00',
    };

    expect(sleepRowFromServer(json('nap')).toEntry().kind, SleepKind.sleep);
    expect(sleepRowFromServer(json('wake')).toEntry().kind, SleepKind.wake);
    expect(sleepRowFromServer(json('wake')).createdAt.microsecond, 456);
  });

  test('order is by date, then time, then the last saved first', () async {
    await sleeps.save(moment('old', date: '2026-12-13', time: '23:00'));
    await sleeps.save(moment('b', kind: SleepKind.wake));
    now = now.add(const Duration(microseconds: 1));
    await sleeps.save(moment('a'));
    await sleeps.save(moment('late', time: '09:00'));

    expect(await savedIds(), ['late', 'a', 'b', 'old']);
  });

  test('changing a moment keeps its place', () async {
    await sleeps.save(moment('first'));
    now = now.add(const Duration(minutes: 1));
    await sleeps.save(moment('second'));
    now = now.add(const Duration(minutes: 1));
    await sleeps.save(moment('first', kind: SleepKind.wake));

    expect(await savedIds(), ['second', 'first']);
  });

  test('the outbox keeps the latest change under the server table', () async {
    await sleeps.save(moment('a'));
    final first = (await database.select(database.outbox).get()).single;
    expect(first.logTable, 'sleep_logs');
    expect(first.action, OutboxAction.save);

    await sleeps.delete('a');
    final second = (await database.select(database.outbox).get()).single;
    expect(second.action, OutboxAction.delete);
    expect(await savedIds(), isEmpty);
  });

  test('a moment and the outbox are written together or not at all', () async {
    await sleeps.save(moment('kept'));
    await database.customStatement('DROP TABLE outbox');

    await expectLater(sleeps.save(moment('new')), throwsA(anything));
    await expectLater(sleeps.delete('kept'), throwsA(anything));

    expect(await savedIds(), ['kept']);
  });

  test("two accounts don't see or change each other's moments", () async {
    final others = sleepsOf('user-2');
    await sleeps.save(moment('a'));
    await others.save(moment('a', kind: SleepKind.wake));

    await sleeps.delete('a');

    expect(await savedIds(), isEmpty);
    expect(await others.watchAll().first, [moment('a', kind: SleepKind.wake)]);
  });

  test('the sync table finds a moment by its account', () async {
    await sleeps.save(moment('a'));
    final table = SleepSyncTable(database);

    expect(table.name, 'sleep_logs');
    expect(
      await table.rowForServer('user-1', 'a'),
      containsPair('kind', 'sleep'),
    );
    expect(await table.rowForServer('user-2', 'a'), isNull);
  });
}
