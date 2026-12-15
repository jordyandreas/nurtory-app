import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:nurtory/core/database/tables.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_database.g.dart';

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final database = AppDatabase(driftDatabase(name: 'nurtory'));
  ref.onDispose(database.close);
  return database;
}

/// What the screens read. It holds the logs of every account used on this
/// phone, so each query has to filter by user.
@DriftDatabase(tables: [FeedLogs, PumpLogs, SleepLogs, Outbox])
class AppDatabase extends _$AppDatabase {
  new(super.e);

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      if (from < 2) await migrator.addColumn(outbox, outbox.rejection);
      if (from < 3) {
        await migrator.createTable(pumpLogs);
        await migrator.createIndex(pumpLogsUserDate);
      }
      if (from < 4) {
        await migrator.createTable(sleepLogs);
        await migrator.createIndex(sleepLogsUserDate);
      }
    },
  );

  /// Queues a change for the server, replacing an older one to the same log.
  ///
  /// Call it in the transaction that changes the log. Otherwise a crash in
  /// between could leave a log that is never sent.
  Future<void> enqueue(
    TableInfo<Table, Object?> table, {
    required String userId,
    required String logId,
    required OutboxAction action,
  }) => into(outbox).insert(
    OutboxCompanion.insert(
      userId: userId,
      logTable: table.actualTableName,
      logId: logId,
      action: action,
    ),
    mode: InsertMode.insertOrReplace,
  );

  /// How many logs of an account wait to be sent, or were refused.
  Future<int> unsentCount(String userId) {
    final count = outbox.sequence.count();
    final query = selectOnly(outbox)
      ..addColumns([count])
      ..where(outbox.userId.equals(userId));
    return query.map((row) => row.read(count)!).getSingle();
  }

  /// Removes everything of one account from this phone, unsent changes
  /// included. It covers new tables too, so each one needs a `user_id`.
  Future<void> deleteUserData(String userId) => transaction(() async {
    for (final table in allTables) {
      await customUpdate(
        'DELETE FROM ${table.actualTableName} WHERE user_id = ?',
        variables: [Variable(userId)],
        updates: {table},
        updateKind: UpdateKind.delete,
      );
    }
  });
}
