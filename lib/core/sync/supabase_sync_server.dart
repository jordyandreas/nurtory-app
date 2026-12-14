import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' show ClientException;
import 'package:nurtory/core/sync/sync_server.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseSyncServer implements SyncServer {
  const new(this._client);

  static const _timeout = Duration(seconds: 20);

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

  Future<void> _guard(String userId, Future<void> Function() request) async {
    // Without this, a change could be sent as nobody, or as the next account.
    if (_client.auth.currentUser?.id != userId) throw const SessionEnded();
    try {
      await request().timeout(_timeout);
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
