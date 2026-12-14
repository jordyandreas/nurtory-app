import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';

part 'feed_summary.freezed.dart';

@freezed
abstract class FeedSummary with _$FeedSummary {
  const factory({
    required int count,
    required int totalMl,
    required int nursingMinutes,

    /// Per bottle. Null without any bottle, which is not the same as 0 ml.
    int? averageMl,
  }) = _FeedSummary;

  factory of(Iterable<FeedEntry> entries) {
    var count = 0;
    var bottles = 0;
    var totalMl = 0;
    var nursingMinutes = 0;
    for (final entry in entries) {
      count++;
      switch (entry) {
        case Nursing(:final minutes):
          nursingMinutes += minutes ?? 0;
        // A bottle without an amount is a feed, but would skew the average.
        case BottleFeed(:final amountMl?):
          bottles++;
          totalMl += amountMl;
        case BottleFeed():
          break;
      }
    }
    return FeedSummary(
      count: count,
      totalMl: totalMl,
      nursingMinutes: nursingMinutes,
      averageMl: bottles == 0 ? null : (totalMl / bottles).round(),
    );
  }
}

/// The newest feed. When two share a minute, the one that comes first wins,
/// because lists are ordered with the last saved feed first.
FeedEntry? latestFeed(Iterable<FeedEntry> entries) {
  FeedEntry? latest;
  for (final entry in entries) {
    if (latest == null || entry.loggedAt.compareTo(latest.loggedAt) > 0) {
      latest = entry;
    }
  }
  return latest;
}
