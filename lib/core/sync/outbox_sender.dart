import 'package:drift/drift.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/database/tables.dart';
import 'package:nurtory/core/sync/sync_server.dart';
import 'package:nurtory/core/sync/sync_table.dart';

enum SendResult { done, serverUnavailable, sessionEnded }

/// Sends the waiting changes of one account, oldest first.
class OutboxSender {
  new(
    this._database,
    this._server, {
    required this._userId,
    required Iterable<SyncTable> tables,
  }) : _tables = {for (final table in tables) table.name: table};

  final AppDatabase _database;
  final SyncServer _server;
  final String _userId;
  final Map<String, SyncTable> _tables;

  /// The number of the newest waiting change. Emits when that changes.
  Stream<int?> watchNewest() {
    final newest = _database.outbox.sequence.max();
    final query = _database.selectOnly(_database.outbox)
      ..addColumns([newest])
      ..where(_isWaiting(_database.outbox));
    return query.map((row) => row.read(newest)).watchSingle().distinct();
  }

  /// Keeps going until nothing is waiting, or until no change can be sent.
  Future<SendResult> sendAll() async {
    while (true) {
      final entry = await _next();
      if (entry == null) return SendResult.done;
      try {
        await _send(entry);
        await _remove(entry);
      } on ServerUnavailable {
        return SendResult.serverUnavailable;
      } on SessionEnded {
        return SendResult.sessionEnded;
      } on ChangeRejected catch (error) {
        // One bad change must not hold up the ones behind it.
        await _markRejected(entry, error.reason);
      }
    }
  }

  Expression<bool> _isWaiting($OutboxTable row) =>
      row.userId.equals(_userId) & row.rejection.isNull();

  Future<OutboxEntry?> _next() =>
      (_database.select(_database.outbox)
            ..where(_isWaiting)
            ..orderBy([(row) => OrderingTerm.asc(row.sequence)])
            ..limit(1))
          .getSingleOrNull();

  Future<void> _send(OutboxEntry entry) async {
    switch (entry.action) {
      case OutboxAction.save:
        final table = _tables[entry.logTable];
        if (table == null) {
          throw StateError('No SyncTable for ${entry.logTable}');
        }
        final row = await table.rowForServer(_userId, entry.logId);
        if (row != null) await _server.save(entry.logTable, row);
      case OutboxAction.delete:
        await _server.delete(entry.logTable, userId: _userId, id: entry.logId);
    }
  }

  // Both look for the number, not the log. If the log changed again while it
  // was being sent, the new change has another number and stays in the queue.

  Future<void> _remove(OutboxEntry entry) => (_database.delete(
    _database.outbox,
  )..where((row) => row.sequence.equals(entry.sequence))).go();

  Future<void> _markRejected(OutboxEntry entry, String reason) =>
      (_database.update(_database.outbox)
            ..where((row) => row.sequence.equals(entry.sequence)))
          .write(OutboxCompanion(rejection: Value(reason)));
}
