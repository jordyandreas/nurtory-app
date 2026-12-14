import 'package:drift/drift.dart';
import 'package:nurtory/core/database/app_database.dart';

/// A table that is kept equal to the server's. Each feature adds its own, with
/// only what differs: how a row looks on the server.
///
/// [T] is the Drift table and [D] one row of it.
abstract class SyncTable<T extends Table, D extends Insertable<D>> {
  const new(this.database);

  final AppDatabase database;

  TableInfo<T, D> get table;

  String idOf(D row);

  Map<String, Object?> toServer(D row);

  D fromServer(Map<String, Object?> json);

  /// The same name on this phone and on the server.
  String get name => table.actualTableName;

  /// The log as the server expects it, or null when it is not on this phone.
  Future<Map<String, Object?>?> rowForServer(
    String userId,
    String logId,
  ) async {
    final row =
        await (database.select(table)..where(
              (_) =>
                  _column('user_id').equals(userId) &
                  _column('id').equals(logId),
            ))
            .getSingleOrNull();
    return row == null ? null : toServer(row);
  }

  /// Makes this phone equal to the server, where [serverRows] has to be
  /// everything the server has. A log that is missing there gets deleted here.
  ///
  /// Logs in the outbox are left alone, or the user's change would be undone.
  Future<void> reconcile(
    String userId,
    List<Map<String, Object?>> serverRows,
  ) => database.transaction(() async {
    final changedHere = await _idsInOutbox(userId);
    final localRows = {
      for (final row in await (database.select(
        table,
      )..where((_) => _column('user_id').equals(userId))).get())
        idOf(row): row,
    };

    final toSave = <D>[];
    final gone = localRows.keys.toSet();
    for (final json in serverRows) {
      final row = fromServer(json);
      final id = idOf(row);
      gone.remove(id);
      if (changedHere.contains(id)) continue;
      // Skipping equal rows keeps the screens from rebuilding for nothing.
      if (localRows[id] != row) toSave.add(row);
    }
    gone.removeAll(changedHere);

    await database.batch((batch) {
      batch.insertAllOnConflictUpdate(table, toSave);
      for (final id in gone) {
        batch.deleteWhere(
          table,
          (_) => _column('user_id').equals(userId) & _column('id').equals(id),
        );
      }
    });
  });

  Future<Set<String>> _idsInOutbox(String userId) async {
    final entries =
        await (database.select(database.outbox)..where(
              (row) => row.userId.equals(userId) & row.logTable.equals(name),
            ))
            .get();
    return {for (final entry in entries) entry.logId};
  }

  GeneratedColumn<String> _column(String name) =>
      table.columnsByName[name]! as GeneratedColumn<String>;
}
