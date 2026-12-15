import 'dart:async';

import 'package:nurtory/core/sync/sync_server.dart';

/// Keeps rows in memory, like the server would.
class FakeSyncServer implements SyncServer {
  /// The rows of each table, by id.
  final tables = <String, Map<String, Map<String, Object?>>>{};

  /// The rows of [table] by id.
  Map<String, Map<String, Object?>> rowsOf(String table) =>
      tables.putIfAbsent(table, () => {});

  /// The feeds, which most tests are about.
  Map<String, Map<String, Object?>> get rows => rowsOf('feed_logs');

  /// Every request that was tried, such as `save a`.
  final requests = <String>[];

  /// The [requests] without the ones that only read.
  List<String> get sent => [
    for (final request in requests)
      if (!request.startsWith('fetch')) request,
  ];

  /// Set it to make every request fail.
  SyncException? failure;

  /// Rows with these ids are refused.
  final rejectedIds = <String>{};

  /// Runs while a request is on its way.
  Future<void> Function()? duringRequest;

  @override
  Future<void> save(String table, Map<String, Object?> row) async {
    final id = row['id']! as String;
    await _request('save $id', id);
    rowsOf(table)[id] = row;
  }

  @override
  Future<void> delete(
    String table, {
    required String userId,
    required String id,
  }) async {
    await _request('delete $id', id);
    rowsOf(table).remove(id);
  }

  /// How many rows the server gives at once, whatever was asked for.
  int pageSize = 1000;

  @override
  Future<List<Map<String, Object?>>> fetchPage(
    String table, {
    required String userId,
    String? afterId,
  }) async {
    await _request('fetch after $afterId', '');
    final rows = rowsOf(table);
    final ids = [
      for (final MapEntry(:key, :value) in rows.entries)
        if (value['user_id'] == userId &&
            (afterId == null || key.compareTo(afterId) > 0))
          key,
    ]..sort();
    return [
      for (final id in ids.take(pageSize))
        {'created_at': '2026-12-14T08:00:00.123456+00:00', ...rows[id]!},
    ];
  }

  Future<void> _request(String name, String id) async {
    requests.add(name);
    final duringRequest = this.duringRequest;
    this.duringRequest = null;
    await duringRequest?.call();
    if (failure case final failure?) throw failure;
    if (rejectedIds.contains(id)) throw const ChangeRejected('23514 refused');
  }
}
