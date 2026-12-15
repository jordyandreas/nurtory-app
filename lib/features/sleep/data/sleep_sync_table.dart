import 'package:drift/drift.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/sync/sync_table.dart';
import 'package:nurtory/features/sleep/data/sleep_mapper.dart';

class SleepSyncTable extends SyncTable<$SleepLogsTable, SleepRow> {
  const new(super.database);

  @override
  TableInfo<$SleepLogsTable, SleepRow> get table => database.sleepLogs;

  @override
  String idOf(SleepRow row) => row.id;

  @override
  Map<String, Object?> toServer(SleepRow row) => row.toServer();

  @override
  SleepRow fromServer(Map<String, Object?> json) => sleepRowFromServer(json);
}
