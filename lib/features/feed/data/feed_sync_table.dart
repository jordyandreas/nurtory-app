import 'package:drift/drift.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/sync/sync_table.dart';
import 'package:nurtory/features/feed/data/feed_mapper.dart';

class FeedSyncTable extends SyncTable<$FeedLogsTable, FeedRow> {
  const new(super.database);

  @override
  TableInfo<$FeedLogsTable, FeedRow> get table => database.feedLogs;

  @override
  String idOf(FeedRow row) => row.id;

  @override
  Map<String, Object?> toServer(FeedRow row) => row.toServer();

  @override
  FeedRow fromServer(Map<String, Object?> json) => feedRowFromServer(json);
}
