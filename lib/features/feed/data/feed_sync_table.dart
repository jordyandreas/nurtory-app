import 'package:drift/drift.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/sync/sync_table.dart';
import 'package:nurtory/features/feed/data/feed_mapper.dart';

class FeedSyncTable implements SyncTable {
  const new(this._database);

  final AppDatabase _database;

  @override
  String get name => _database.feedLogs.actualTableName;

  @override
  Future<Map<String, Object?>?> rowForServer(
    String userId,
    String logId,
  ) async {
    final row =
        await (_database.select(
              _database.feedLogs,
            )..where((row) => row.userId.equals(userId) & row.id.equals(logId)))
            .getSingleOrNull();
    return row?.toServer();
  }
}
