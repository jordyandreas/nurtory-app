import 'package:drift/drift.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';

const _nursing = 'breast';
const _breastMilk = 'bottle-breast';
const _formula = 'formula';

extension FeedRowToEntry on FeedRow {
  /// Values this version doesn't know must not crash the app. The fallbacks
  /// are the same as in the web app.
  FeedEntry toEntry() {
    final loggedAt = LogTime(loggedDate, loggedTime);
    if (kind == _nursing) {
      return FeedEntry.nursing(
        id: id,
        loggedAt: loggedAt,
        side: FeedSide.values.asNameMap()[side],
        minutes: durationMin,
      );
    }
    return FeedEntry.bottle(
      id: id,
      loggedAt: loggedAt,
      milk: kind == _formula ? BottleMilk.formula : BottleMilk.breastMilk,
      amountMl: amountMl,
    );
  }

  /// Without `created_at`, which the server sets itself.
  Map<String, Object?> toServer() => {
    'id': id,
    'user_id': userId,
    'logged_date': loggedDate,
    'logged_time': '$loggedTime:00',
    'kind': kind,
    'side': side,
    'duration_min': durationMin,
    'amount_ml': amountMl,
  };
}

/// The server sends a time as `HH:mm:ss`. Only hours and minutes are kept.
FeedRow feedRowFromServer(Map<String, Object?> json) => FeedRow(
  id: json['id']! as String,
  userId: json['user_id']! as String,
  loggedDate: json['logged_date']! as String,
  loggedTime: (json['logged_time']! as String).substring(0, 5),
  kind: json['kind']! as String,
  side: json['side'] as String?,
  durationMin: json['duration_min'] as int?,
  amountMl: json['amount_ml'] as int?,
  createdAt: DateTime.parse(json['created_at']! as String),
);

extension FeedEntryToRow on FeedEntry {
  /// Columns that don't belong to this kind of feed are set to null, not left
  /// out. Otherwise nursing changed into a bottle would keep its side.
  FeedLogsCompanion toCompanion(String userId) {
    final entry = this;
    return FeedLogsCompanion(
      id: Value(id),
      userId: Value(userId),
      loggedDate: Value(loggedAt.date),
      loggedTime: Value(loggedAt.time),
      kind: Value(switch (entry) {
        Nursing() => _nursing,
        BottleFeed(milk: BottleMilk.breastMilk) => _breastMilk,
        BottleFeed(milk: BottleMilk.formula) => _formula,
      }),
      side: Value(entry is Nursing ? entry.side?.name : null),
      durationMin: Value(entry is Nursing ? entry.minutes : null),
      amountMl: Value(entry is BottleFeed ? entry.amountMl : null),
    );
  }
}
