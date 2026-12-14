import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' show ClientException;
import 'package:nurtory/core/sync/sync_server.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseSyncServer implements SyncServer {
  const new(this._client);

  static const _timeout = Duration(seconds: 20);
  static const _pageSize = 1000;

  final SupabaseClient _client;

  @override
  Future<void> save(String table, Map<String, Object?> row) =>
      _guard(row['user_id']! as String, () async {
        final saved = await _client.from(table).upsert(row).select('id');
        if (saved.isEmpty) throw const ChangeRejected('nothing was saved');
      });

  @override
  Future<void> delete(
    String table, {
    required String userId,
    required String id,
  }) => _guard(
    userId,
    // Reading the result back proves that the answer came from the database.
    () => _client
        .from(table)
        .delete()
        .eq('user_id', userId)
        .eq('id', id)
        .select('id'),
  );

  @override
  Future<List<Map<String, Object?>>> fetchPage(
    String table, {
    required String userId,
    String? afterId,
  }) => _guard(userId, () {
    final query = _client.from(table).select().eq('user_id', userId);
    return (afterId == null ? query : query.gt('id', afterId))
        .order('id', ascending: true)
        .limit(_pageSize);
  });

  Future<T> _guard<T>(String userId, Future<T> Function() request) async {
    // Without this, a change could be sent as nobody, or as the next account.
    _checkUser(userId);
    try {
      final result = await request().timeout(_timeout);
      // Row level security answers a signed-out request with no rows instead
      // of an error, which would look like everything was deleted.
      _checkUser(userId);
      return result;
    } on TimeoutException {
      throw const ServerUnavailable();
    } on ClientException {
      throw const ServerUnavailable();
    } on IOException {
      // Failed secure connections, for example on public Wi-Fi.
      throw const ServerUnavailable();
    } on AuthRetryableFetchException {
      // The token expired and can't be refreshed while offline.
      throw const ServerUnavailable();
    } on AuthException {
      throw const SessionEnded();
    } on PostgrestException catch (error) {
      throw _toSyncException(error);
    }
  }

  void _checkUser(String userId) {
    if (_client.auth.currentUser?.id != userId) throw const SessionEnded();
  }

  static final _httpStatus = RegExp(r'^\d{3}$');

  /// Postgres error classes that are about the server, not about the change:
  /// connection, rollback, resources, locks, shutdown, system, and internal.
  static const _serverTrouble = {'08', '40', '53', '55', '57', '58', 'XX'};

  static SyncException _toSyncException(PostgrestException error) {
    final code = error.code ?? '';
    // PGRST30x: the token is missing, expired, or invalid.
    if (code == '401' || code.startsWith('PGRST30')) {
      return const SessionEnded();
    }
    // An HTTP status instead of a database code means that the request never
    // reached the database. PGRST00x: the API can't reach it either.
    if (code.isEmpty ||
        code == 'null' ||
        _httpStatus.hasMatch(code) ||
        code.startsWith('PGRST00') ||
        _serverTrouble.contains(code.substring(0, 2))) {
      return const ServerUnavailable();
    }
    return ChangeRejected('$code ${error.message}');
  }
}
