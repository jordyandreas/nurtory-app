import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/format/log_texts.dart';
import 'package:nurtory/core/time/summary_period.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_timeline.dart';
import 'package:nurtory/l10n/l10n.dart';

extension SleepTexts on AppLocalizations {
  /// `Tidur` or `Bangun`.
  String sleepMoment(SleepKind kind) => switch (kind) {
    SleepKind.sleep => sleepMomentSleep,
    SleepKind.wake => sleepMomentWake,
  };

  /// What WhatsApp gets, the same as the web app's text: the moment, and for
  /// a wake with a sleep before it, how long the baby slept. [entries] may
  /// still hold the moment as it was before a change.
  String sleepShareText(SleepEntry entry, List<SleepEntry> entries) {
    // The web writes the stored time, so it is 24-hour in every language.
    final heading = '${sleepMoment(entry.kind)} · ${entry.loggedAt.time}';
    final minutes = SleepTimeline([
      entry,
      ...entries.where((other) => other.id != entry.id),
    ]).durations[entry.id];
    if (minutes == null) return heading;
    return '$heading\n'
        '${sleepDurationPreview(duration(Duration(minutes: minutes)))}';
  }

  /// What a history row says under the moment, so the rows of one day only
  /// add up to that day's sleep. Empty when there is nothing to say, also
  /// for 0 minutes, like the web: a wake at 00:00 had no sleep that day.
  String sleepRowDetails(SleepEntry entry, SleepRowMinutes rows) {
    String of(int minutes) => duration(Duration(minutes: minutes));
    switch (entry.kind) {
      case SleepKind.sleep:
        final minutes = rows.untilMidnight[entry.id];
        return (minutes ?? 0) == 0
            ? ''
            : sleepDurationUntilMidnight(of(minutes!));
      case SleepKind.wake:
        final minutes = rows.onWakeDay[entry.id];
        if (minutes == null || minutes == 0) return '';
        return rows.crossedMidnight.contains(entry.id)
            ? sleepDurationSinceMidnight(of(minutes))
            : sleepDurationPreview(of(minutes));
    }
  }

  /// What the number of sleeps in a summary counts, the same as in the web
  /// app: `sesi hari ini` or `sesi dalam 7 hari terakhir`.
  String sleepCount(
    SummaryPeriod period, {
    required DateTime chosenDay,
    required DateTime today,
    required AppFormats formats,
  }) => switch (period) {
    ChosenDay() when chosenDay == today => sleepCountToday,
    ChosenDay() => sleepCountOnDay(formats.shortDate(chosenDay)),
    LastDays(:final count) => sleepCountLastDays(count),
    DateSpan(:final from, :final to) => sleepCountSpan(
      formats.dayMonth(from),
      formats.shortDate(to),
    ),
  };
}
