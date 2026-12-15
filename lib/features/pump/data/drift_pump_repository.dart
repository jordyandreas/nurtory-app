import 'package:drift/drift.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/database/tables.dart';
import 'package:nurtory/core/time/clock.dart';
import 'package:nurtory/features/pump/data/pump_mapper.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/pump/domain/pump_repository.dart';

class DriftPumpRepository implements PumpRepository {
  const new(this._database, {required this._userId, required this._clock});

  final AppDatabase _database;
  final String _userId;
  final Clock _clock;

  @override
  Stream<List<PumpEntry>> watchAll() {
    final query = _database.select(_database.pumpLogs)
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
  Future<void> save(PumpEntry entry) {
    final row = entry.toCompanion(_userId);
    return _database.transaction(() async {
      await _database
          .into(_database.pumpLogs)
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
      _database.pumpLogs,
    )..where((row) => row.userId.equals(_userId) & row.id.equals(id))).go();
    await _enqueue(id, OutboxAction.delete);
  });

  Future<void> _enqueue(String id, OutboxAction action) => _database.enqueue(
    _database.pumpLogs,
    userId: _userId,
    logId: id,
    action: action,
  );
}
