import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/feed/domain/feed_summary.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/pump/domain/pump_summary.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_timeline.dart';

part 'today_activity.freezed.dart';

/// What was logged on one day, for the Home card. The same totals as the web
/// app's `todayTotals`, for the kinds this app has so far.
@freezed
abstract class TodayActivity with _$TodayActivity {
  const factory({
    required int logCount,
    required int feedCount,
    required int feedMl,
    required int pumpCount,
    required int pumpMl,

    /// Finished sleep on the day, a night across midnight included. A sleep
    /// that is still running is not in it.
    required int sleepMinutes,
  }) = _TodayActivity;

  /// [date] looks like `2026-12-14`. Sleep needs every moment, because a
  /// night that began the day before still counts for its last part.
  factory of({
    required String date,
    required Iterable<FeedEntry> feeds,
    required Iterable<PumpEntry> pumps,
    required List<SleepEntry> sleeps,
  }) {
    bool onDay(LogTime loggedAt) => loggedAt.date == date;
    final dayFeeds = feeds.where((entry) => onDay(entry.loggedAt)).toList();
    final dayPumps = pumps.where((entry) => onDay(entry.loggedAt)).toList();
    final daySleeps = sleeps.where((entry) => onDay(entry.loggedAt)).length;
    final feedSummary = FeedSummary.of(dayFeeds);
    final pumpSummary = PumpSummary.of(dayPumps);
    return TodayActivity(
      logCount: dayFeeds.length + dayPumps.length + daySleeps,
      feedCount: dayFeeds.length,
      feedMl: feedSummary.totalMl,
      pumpCount: pumpSummary.count,
      pumpMl: pumpSummary.totalMl,
      sleepMinutes: SleepTimeline(sleeps).minutesByDay[date] ?? 0,
    );
  }
}

/// The greeting for the hour of the day, the same hours as the web app.
enum Greeting {
  morning,
  afternoon,
  evening,
  night;

  factory at(DateTime now) => switch (now.hour) {
    >= 5 && < 12 => morning,
    >= 12 && < 17 => afternoon,
    >= 17 && < 21 => evening,
    _ => night,
  };
}
