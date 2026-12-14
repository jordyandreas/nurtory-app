/// The server, as far as sync needs it. All calls are safe to repeat, so a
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

  /// The next rows in the order of their ids, or none when [afterId] was the
  /// last one.
  ///
  /// Continuing after an id, instead of skipping a number of rows, means that
  /// a row deleted in the meantime can't make another one fall between two
  /// pages.
  ///
  /// Throws a [SyncException].
  Future<List<Map<String, Object?>>> fetchPage(
    String table, {
    required String userId,
    String? afterId,
  });
}

/// How a round of sending or pulling ended.
enum SyncResult { done, serverUnavailable, sessionEnded }

/// Why a request failed. Each one needs another reaction.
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

/// The server refused this one request. Repeating it unchanged won't help.
class ChangeRejected extends SyncException {
  const new(this.reason);

  final String reason;

  @override
  String toString() => 'ChangeRejected: $reason';
}
