import 'package:nurtory/core/sync/sync_server.dart';

/// Lets nothing be written to the server. Changes wait in the outbox.
///
/// Temporary: it goes away once sending has been tried with the sample
/// account.
class ReadOnlySyncServer implements SyncServer {
  const new(this._server);

  final SyncServer _server;

  @override
  Future<List<Map<String, Object?>>> fetchPage(
    String table, {
    required String userId,
    String? afterId,
  }) => _server.fetchPage(table, userId: userId, afterId: afterId);

  @override
  Future<void> save(String table, Map<String, Object?> row) async =>
      throw const ServerUnavailable();

  @override
  Future<void> delete(
    String table, {
    required String userId,
    required String id,
  }) async => throw const ServerUnavailable();
}
