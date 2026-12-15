import 'package:drift/drift.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/database/tables.dart';
import 'package:nurtory/core/time/clock.dart';
import 'package:nurtory/features/sleep/data/sleep_mapper.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_repository.dart';

class DriftSleepRepository implements SleepRepository {
  const new(this._database, {required this._userId, required this._clock});

  final AppDatabase _database;
  final String _userId;
  final Clock _clock;

  @override
  Stream<List<SleepEntry>> watchAll() {
    final query = _database.select(_database.sleepLogs)
      ..where((row) => row.userId.equals(_userId))
      ..orderBy([
        (row) => OrderingTerm.desc(row.loggedDate),
        (row) => OrderingTerm.desc(row.loggedTime),
        (row) => OrderingTerm.desc(row.createdAt),
        (row) => OrderingTerm.desc(row.id),
      ]);
    return query.map((row) => row.toEntry()).watch();
  }

  @override
  Future<void> save(SleepEntry entry) {
    final row = entry.toCompanion(_userId);
    return _database.transaction(() async {
      await _database
          .into(_database.sleepLogs)
          .insert(
            row.copyWith(createdAt: Value(_clock())),
            // An edit keeps the time the log was first saved.
            onConflict: DoUpdate((_) => row),
          );
      await _enqueue(entry.id, OutboxAction.save);
    });
  }

  @override
  Future<void> delete(String id) => _database.transaction(() async {
    await (_database.delete(
      _database.sleepLogs,
    )..where((row) => row.userId.equals(_userId) & row.id.equals(id))).go();
    await _enqueue(id, OutboxAction.delete);
  });

  Future<void> _enqueue(String id, OutboxAction action) => _database.enqueue(
    _database.sleepLogs,
    userId: _userId,
    logId: id,
    action: action,
  );
}
