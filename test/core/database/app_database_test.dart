import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/database/tables.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
  });

  test('every table has a user_id, so signing out can clear it', () {
    for (final table in database.allTables) {
      expect(
        table.columnsByName,
        contains('user_id'),
        reason: table.actualTableName,
      );
    }
  });

  test('deleting user data leaves other accounts alone', () async {
    for (final userId in ['user-1', 'user-2']) {
      await database
          .into(database.feedLogs)
          .insert(
            FeedLogsCompanion.insert(
              id: 'a',
              userId: userId,
              loggedDate: '2026-12-14',
              loggedTime: '08:00',
              kind: 'formula',
              createdAt: DateTime.utc(2026, 12, 14),
            ),
          );
      await database.enqueue(
        database.feedLogs,
        userId: userId,
        logId: 'a',
        action: OutboxAction.save,
      );
    }

    await database.deleteUserData('user-1');

    final feeds = await database.select(database.feedLogs).get();
    final outbox = await database.select(database.outbox).get();
    expect(feeds.map((row) => row.userId), ['user-2']);
    expect(outbox.map((row) => row.userId), ['user-2']);
  });

  test('updating from version 1 keeps the waiting changes', () async {
    await database.close();
    final old = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) => raw
          ..execute('''
            CREATE TABLE feed_logs (
              id TEXT NOT NULL, user_id TEXT NOT NULL,
              logged_date TEXT NOT NULL, logged_time TEXT NOT NULL,
              kind TEXT NOT NULL, side TEXT, duration_min INTEGER,
              amount_ml INTEGER, created_at INTEGER NOT NULL,
              PRIMARY KEY (user_id, id)
            )''')
          ..execute('''
            CREATE TABLE outbox (
              sequence INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              user_id TEXT NOT NULL, log_table TEXT NOT NULL,
              log_id TEXT NOT NULL, "action" TEXT NOT NULL,
              UNIQUE (user_id, log_table, log_id)
            )''')
          ..execute('''
            INSERT INTO outbox (user_id, log_table, log_id, "action")
            VALUES ('user-1', 'feed_logs', 'a', 'save')''')
          ..userVersion = 1,
      ),
    );
    addTearDown(old.close);

    expect((await old.select(old.outbox).getSingle()).logId, 'a');

    // Reading a missing column gives null, so only writing proves it is there.
    await old
        .update(old.outbox)
        .write(const OutboxCompanion(rejection: Value('refused')));
    expect((await old.select(old.outbox).getSingle()).rejection, 'refused');
  });

  test('updating from version 2 adds pumps and keeps the feeds', () async {
    await database.close();
    final old = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) => raw
          ..execute('''
            CREATE TABLE feed_logs (
              id TEXT NOT NULL, user_id TEXT NOT NULL,
              logged_date TEXT NOT NULL, logged_time TEXT NOT NULL,
              kind TEXT NOT NULL, side TEXT, duration_min INTEGER,
              amount_ml INTEGER, created_at INTEGER NOT NULL,
              PRIMARY KEY (user_id, id)
            )''')
          ..execute('''
            CREATE TABLE outbox (
              sequence INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              user_id TEXT NOT NULL, log_table TEXT NOT NULL,
              log_id TEXT NOT NULL, "action" TEXT NOT NULL,
              rejection TEXT, UNIQUE (user_id, log_table, log_id)
            )''')
          ..execute('''
            INSERT INTO feed_logs (id, user_id, logged_date, logged_time,
              kind, created_at)
            VALUES ('a', 'user-1', '2026-12-14', '08:00', 'formula', 0)''')
          ..userVersion = 2,
      ),
    );
    addTearDown(old.close);

    expect((await old.select(old.feedLogs).getSingle()).id, 'a');
    await old
        .into(old.pumpLogs)
        .insert(
          PumpLogsCompanion.insert(
            id: 'p',
            userId: 'user-1',
            loggedDate: '2026-12-14',
            loggedTime: '09:00',
            amountMl: 0,
            createdAt: DateTime.utc(2026, 12, 14),
          ),
        );
    expect((await old.select(old.pumpLogs).getSingle()).amountMl, 0);
    final indexes = await old
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'index' "
          "AND tbl_name = 'pump_logs'",
        )
        .get();
    expect(
      indexes.map((row) => row.read<String>('name')),
      contains('pump_logs_user_date'),
    );
  });

  test('updating from version 3 adds sleep and keeps the pumps', () async {
    await database.close();
    final old = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) => raw
          ..execute('''
            CREATE TABLE feed_logs (
              id TEXT NOT NULL, user_id TEXT NOT NULL,
              logged_date TEXT NOT NULL, logged_time TEXT NOT NULL,
              kind TEXT NOT NULL, side TEXT, duration_min INTEGER,
              amount_ml INTEGER, created_at INTEGER NOT NULL,
              PRIMARY KEY (user_id, id)
            )''')
          ..execute('''
            CREATE TABLE pump_logs (
              id TEXT NOT NULL, user_id TEXT NOT NULL,
              logged_date TEXT NOT NULL, logged_time TEXT NOT NULL,
              amount_ml INTEGER NOT NULL, created_at INTEGER NOT NULL,
              PRIMARY KEY (user_id, id)
            )''')
          ..execute('''
            CREATE TABLE outbox (
              sequence INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              user_id TEXT NOT NULL, log_table TEXT NOT NULL,
              log_id TEXT NOT NULL, "action" TEXT NOT NULL,
              rejection TEXT, UNIQUE (user_id, log_table, log_id)
            )''')
          ..execute('''
            INSERT INTO pump_logs (id, user_id, logged_date, logged_time,
              amount_ml, created_at)
            VALUES ('p', 'user-1', '2026-12-14', '08:00', 90, 0)''')
          ..userVersion = 3,
      ),
    );
    addTearDown(old.close);

    expect((await old.select(old.pumpLogs).getSingle()).amountMl, 90);
    await old
        .into(old.sleepLogs)
        .insert(
          SleepLogsCompanion.insert(
            id: 's',
            userId: 'user-1',
            loggedDate: '2026-12-14',
            loggedTime: '21:00',
            kind: 'sleep',
            createdAt: DateTime.utc(2026, 12, 14),
          ),
        );
    expect((await old.select(old.sleepLogs).getSingle()).kind, 'sleep');
    final indexes = await old
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'index' "
          "AND tbl_name = 'sleep_logs'",
        )
        .get();
    expect(
      indexes.map((row) => row.read<String>('name')),
      contains('sleep_logs_user_date'),
    );
  });
}
