import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nurtory/core/logs/log_time.dart';

part 'feed_entry.freezed.dart';

enum FeedSide { left, right, both }

enum BottleMilk { breastMilk, formula }

/// One feed. Nursing has a side and a duration, a bottle has an amount, and
/// the two can't be mixed up.
///
/// Values are nullable because the server allows rows without them. The form
/// always fills them in.
@freezed
sealed class FeedEntry with _$FeedEntry {
  const factory nursing({
    required String id,
    required LogTime loggedAt,
    FeedSide? side,
    int? minutes,
  }) = Nursing;

  const factory bottle({
    required String id,
    required LogTime loggedAt,
    required BottleMilk milk,
    int? amountMl,
  }) = BottleFeed;
}
