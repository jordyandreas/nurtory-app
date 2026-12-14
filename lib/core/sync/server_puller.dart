import 'package:nurtory/core/sync/sync_server.dart';
import 'package:nurtory/core/sync/sync_table.dart';

/// Brings everything one account has on the server to this phone.
///
/// The server can't tell what changed or what was deleted since last time, so
/// each pull fetches all rows and compares.
///
/// Nothing may be sent during a pull. A log that is saved and sent while the
/// pages are on their way would be missing from them and look deleted.
class ServerPuller {
  const new(this._server, {required this._userId, required this._tables});

  final SyncServer _server;
  final String _userId;
  final Iterable<SyncTable> _tables;

  Future<SyncResult> pullAll() async {
    try {
      for (final table in _tables) {
        // All pages first. With a missing page, logs would look deleted.
        final rows = await _fetchAll(table.name);
        await table.reconcile(_userId, rows);
      }
      return SyncResult.done;
    } on SessionEnded {
      return SyncResult.sessionEnded;
    } on SyncException {
      return SyncResult.serverUnavailable;
    }
  }

  Future<List<Map<String, Object?>>> _fetchAll(String table) async {
    final rows = <Map<String, Object?>>[];
    while (true) {
      final page = await _server.fetchPage(
        table,
        userId: _userId,
        afterId: rows.isEmpty ? null : rows.last['id']! as String,
      );
      // Only an empty page is the end. A short one can also mean that the
      // server allows fewer rows per page than we asked for.
      if (page.isEmpty) return rows;
      rows.addAll(page);
    }
  }
}
