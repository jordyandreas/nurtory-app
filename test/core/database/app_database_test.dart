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
}
