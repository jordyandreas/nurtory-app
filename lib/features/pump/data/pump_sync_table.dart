import 'package:drift/drift.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/sync/sync_table.dart';
import 'package:nurtory/features/pump/data/pump_mapper.dart';

class PumpSyncTable extends SyncTable<$PumpLogsTable, PumpRow> {
  const new(super.database);

  @override
  TableInfo<$PumpLogsTable, PumpRow> get table => database.pumpLogs;

  @override
  String idOf(PumpRow row) => row.id;

  @override
  Map<String, Object?> toServer(PumpRow row) => row.toServer();

  @override
  PumpRow fromServer(Map<String, Object?> json) => pumpRowFromServer(json);
}
