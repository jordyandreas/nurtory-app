import 'dart:async';

import 'package:nurtory/core/sync/sync_server.dart';

/// Keeps rows in memory, like the server would.
class FakeSyncServer implements SyncServer {
  /// The rows by id.
  final rows = <String, Map<String, Object?>>{};

  /// Every request that was tried, such as `save a`.
  final requests = <String>[];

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
    rows[id] = row;
  }

  @override
  Future<void> delete(
    String table, {
    required String userId,
    required String id,
  }) async {
    await _request('delete $id', id);
    rows.remove(id);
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
