/// The server, as far as sync needs it. Both calls are safe to repeat, so a
/// request whose answer got lost can be sent again.
abstract interface class SyncServer {
  /// Adds the row, or replaces the one with the same id.
  ///
  /// Throws a [SyncException].
  Future<void> save(String table, Map<String, Object?> row);

  /// Succeeds when the row is already gone.
  ///
  /// Throws a [SyncException].
  Future<void> delete(
    String table, {
    required String userId,
    required String id,
  });
}

/// Why a change didn't arrive. Each one needs another reaction.
sealed class SyncException implements Exception {
  const new();
}

/// No connection, or a server that is down or busy. Trying again later helps.
class ServerUnavailable extends SyncException {
  const new();
}

/// The user has to sign in again. Nothing can be sent until then.
class SessionEnded extends SyncException {
  const new();
}

/// The server refused this one change. Sending it again unchanged won't help.
class ChangeRejected extends SyncException {
  const new(this.reason);

  final String reason;

  @override
  String toString() => 'ChangeRejected: $reason';
}
