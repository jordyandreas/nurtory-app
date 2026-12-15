import 'package:drift/drift.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';

extension PumpRowToEntry on PumpRow {
  PumpEntry toEntry() => PumpEntry(
    id: id,
    loggedAt: LogTime(loggedDate, loggedTime),
    amountMl: amountMl,
  );

  /// Without `created_at`, which the server sets itself.
  Map<String, Object?> toServer() => {
    'id': id,
    'user_id': userId,
    'logged_date': loggedDate,
    'logged_time': '$loggedTime:00',
    'amount_ml': amountMl,
  };
}

/// The server sends a time as `HH:mm:ss`. Only hours and minutes are kept.
PumpRow pumpRowFromServer(Map<String, Object?> json) => PumpRow(
  id: json['id']! as String,
  userId: json['user_id']! as String,
  loggedDate: json['logged_date']! as String,
  loggedTime: (json['logged_time']! as String).substring(0, 5),
  amountMl: json['amount_ml']! as int,
  createdAt: DateTime.parse(json['created_at']! as String),
);

extension PumpEntryToRow on PumpEntry {
  PumpLogsCompanion toCompanion(String userId) => PumpLogsCompanion(
    id: Value(id),
    userId: Value(userId),
    loggedDate: Value(loggedAt.date),
    loggedTime: Value(loggedAt.time),
    amountMl: Value(amountMl),
  );
}
