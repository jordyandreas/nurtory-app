import 'package:drift/drift.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';

extension SleepRowToEntry on SleepRow {
  /// A kind this version doesn't know counts as falling asleep, like in the
  /// web app.
  SleepEntry toEntry() => SleepEntry(
    id: id,
    loggedAt: LogTime(loggedDate, loggedTime),
    kind: kind == SleepKind.wake.name ? SleepKind.wake : SleepKind.sleep,
  );

  /// Without `created_at`, which the server sets itself.
  Map<String, Object?> toServer() => {
    'id': id,
    'user_id': userId,
    'logged_date': loggedDate,
    'logged_time': '$loggedTime:00',
    'kind': kind,
  };
}

/// The server sends a time as `HH:mm:ss`. Only hours and minutes are kept.
SleepRow sleepRowFromServer(Map<String, Object?> json) => SleepRow(
  id: json['id']! as String,
  userId: json['user_id']! as String,
  loggedDate: json['logged_date']! as String,
  loggedTime: (json['logged_time']! as String).substring(0, 5),
  kind: json['kind']! as String,
  createdAt: DateTime.parse(json['created_at']! as String),
);

extension SleepEntryToRow on SleepEntry {
  /// The names match the server's: `sleep` and `wake`.
  SleepLogsCompanion toCompanion(String userId) => SleepLogsCompanion(
    id: Value(id),
    userId: Value(userId),
    loggedDate: Value(loggedAt.date),
    loggedTime: Value(loggedAt.time),
    kind: Value(kind.name),
  );
}
