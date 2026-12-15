import 'dart:math';

import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';

part 'sleep_timeline.freezed.dart';

/// Past this, a sleep without a wake is more likely a missed wake log than a
/// real sleep.
const forgottenSleep = Duration(hours: 14);

/// A wake further than this from the sleep before it is left unpaired: one of
/// the two moments was likely not logged.
const _longestPair = Duration(hours: 24);

/// The time between two moments that belong together: a sleep and the wake
/// after it, or a wake and the sleep after it.
@immutable
class SleepStretch {
  const new(this.start, this.end);

  final SleepEntry start;
  final SleepEntry end;

  DateTime get startsAt => start.loggedAt.toDateTime();
  DateTime get endsAt => end.loggedAt.toDateTime();
  int get minutes => _minutes(endsAt.difference(startsAt));
}

/// How long the history rows show, so the rows of one day only add up to the
/// sleep of that day.
@immutable
class SleepRowMinutes {
  const new({
    required this.untilMidnight,
    required this.onWakeDay,
    required this.crossedMidnight,
  });

  /// Sleep id to the minutes until midnight, only for a sleep whose wake is on
  /// a later day.
  final Map<String, int> untilMidnight;

  /// Wake id to the minutes on the day of the wake: from midnight when the
  /// sleep began the day before.
  final Map<String, int> onWakeDay;

  /// Wakes whose sleep began on an earlier day.
  final Set<String> crossedMidnight;
}

/// The sleep rules of the web app, worked out once for all moments.
///
/// Moments are logged one at a time. A wake pairs with the latest sleep before
/// it, as long as no other wake sits in between, and the same the other way
/// round for awake time. A pair longer than 24 hours does not count.
class SleepTimeline {
  factory(Iterable<SleepEntry> entries) {
    final list = entries.toList();
    // Lists come with the last saved moment first. Reversing before a stable
    // sort keeps moments of the same minute in the order they were saved.
    final sorted = list.reversed.toList();
    mergeSort(sorted, compare: (a, b) => a.loggedAt.compareTo(b.loggedAt));
    return SleepTimeline._(
      latestLog(list, (entry) => entry.loggedAt),
      sleeps: _pairs(sorted, from: SleepKind.sleep),
      awake: _pairs(sorted, from: SleepKind.wake),
    );
  }

  new _(this._latest, {required this.sleeps, required this.awake});

  final SleepEntry? _latest;

  /// Finished sleeps, oldest first.
  final List<SleepStretch> sleeps;

  /// Awake times from a wake to the next sleep, oldest first.
  final List<SleepStretch> awake;

  static List<SleepStretch> _pairs(
    List<SleepEntry> sorted, {
    required SleepKind from,
  }) {
    final pairs = <SleepStretch>[];
    SleepEntry? pending;
    for (final entry in sorted) {
      if (entry.kind == from) {
        pending = entry;
        continue;
      }
      if (pending != null) {
        final pair = SleepStretch(pending, entry);
        final length = pair.endsAt.difference(pair.startsAt);
        if (length > Duration.zero && length <= _longestPair) pairs.add(pair);
      }
      pending = null;
    }
    return pairs;
  }

  /// The latest moment, when it is a sleep: the baby is likely still asleep.
  SleepEntry? get activeSleep =>
      _latest?.kind == SleepKind.sleep ? _latest : null;

  /// Sleep length per wake id. A wake without a sleep before it has none.
  late final Map<String, int> durations = {
    for (final sleep in sleeps) sleep.end.id: sleep.minutes,
  };

  /// Finished sleep per `yyyy-MM-dd`. A sleep across midnight counts toward
  /// both days.
  late final Map<String, int> minutesByDay = () {
    final byDay = <String, int>{};
    for (final sleep in sleeps) {
      _addByDay(byDay, sleep.startsAt, sleep.endsAt);
    }
    return byDay;
  }();

  late final SleepRowMinutes rowMinutes = () {
    final untilMidnight = <String, int>{};
    final onWakeDay = <String, int>{};
    final crossedMidnight = <String>{};
    for (final sleep in sleeps) {
      final start = sleep.startsAt;
      final end = sleep.endsAt;
      final wakeDay = _startOfDay(end);
      if (start.isBefore(wakeDay)) {
        untilMidnight[sleep.start.id] = _minutes(
          _nextMidnight(start).difference(start),
        );
        onWakeDay[sleep.end.id] = _minutes(end.difference(wakeDay));
        crossedMidnight.add(sleep.end.id);
      } else {
        onWakeDay[sleep.end.id] = sleep.minutes;
      }
    }
    return SleepRowMinutes(
      untilMidnight: untilMidnight,
      onWakeDay: onWakeDay,
      crossedMidnight: crossedMidnight,
    );
  }();

  /// The minutes of each finished sleep inside the days [from] to [to], both
  /// included. A sleep that only touches the edge is cut at midnight.
  List<int> sleepsBetween(String from, String to) => [
    for (final sleep in sleeps)
      if (_clipped(sleep, from, to) case final minutes when minutes > 0)
        minutes,
  ];

  /// Awake minutes inside the days [from] to [to], both included.
  int awakeBetween(String from, String to) => awake
      .map((stretch) => _clipped(stretch, from, to))
      .where((minutes) => minutes > 0)
      .sum;

  /// Minutes since [entry], never below 0.
  static int elapsedSince(SleepEntry entry, DateTime now) =>
      max(0, _minutes(now.difference(entry.loggedAt.toDateTime())));

  /// Whether the baby has been asleep so long that the wake was likely
  /// forgotten.
  bool forgotWake(DateTime now) => switch (activeSleep) {
    final active? => elapsedSince(active, now) >= forgottenSleep.inMinutes,
    null => false,
  };

  /// The running sleep's minutes on [date] so far. 0 once the wake was likely
  /// forgotten.
  int ongoingSleepOn(String date, DateTime now) =>
      _ongoingOn(activeSleep, date, now);

  /// The current awake time's minutes on [date] so far. 0 once the next sleep
  /// was likely forgotten.
  int ongoingAwakeOn(String date, DateTime now) =>
      _ongoingOn(_latest?.kind == SleepKind.wake ? _latest : null, date, now);

  static int _ongoingOn(SleepEntry? since, String date, DateTime now) {
    if (since == null || elapsedSince(since, now) >= forgottenSleep.inMinutes) {
      return 0;
    }
    final byDay = <String, int>{};
    _addByDay(byDay, since.loggedAt.toDateTime(), now);
    return byDay[date] ?? 0;
  }

  static int _clipped(SleepStretch stretch, String from, String to) {
    final rangeStart = DateTime.parse(from);
    final rangeEnd = _nextMidnight(DateTime.parse(to));
    final start = stretch.startsAt.isAfter(rangeStart)
        ? stretch.startsAt
        : rangeStart;
    final end = stretch.endsAt.isBefore(rangeEnd) ? stretch.endsAt : rangeEnd;
    return _minutes(end.difference(start));
  }

  /// Adds the minutes from [start] to [end] to [into], split at each midnight.
  static void _addByDay(Map<String, int> into, DateTime start, DateTime end) {
    var cursor = start;
    while (cursor.isBefore(end)) {
      final midnight = _nextMidnight(cursor);
      final stop = midnight.isBefore(end) ? midnight : end;
      final day = LogTime.from(cursor).date;
      into[day] = (into[day] ?? 0) + _minutes(stop.difference(cursor));
      cursor = stop;
    }
  }
}

/// The count, total, longest and average of the sleeps in a period.
@freezed
abstract class SleepSummary with _$SleepSummary {
  const factory({
    required int count,
    required int totalMinutes,
    required int longestMinutes,

    /// 0 without any sleep, as on the web.
    required int averageMinutes,
  }) = _SleepSummary;

  factory of(List<int> minutes) {
    final total = minutes.sum;
    return SleepSummary(
      count: minutes.length,
      totalMinutes: total,
      longestMinutes: minutes.fold(0, max),
      averageMinutes: minutes.isEmpty ? 0 : (total / minutes.length).round(),
    );
  }
}

DateTime _startOfDay(DateTime value) =>
    DateTime(value.year, value.month, value.day);

/// The next local midnight. Adding a day to the date, not 24 hours, keeps it
/// right on the days the clock moves for summer time.
DateTime _nextMidnight(DateTime value) =>
    DateTime(value.year, value.month, value.day + 1);

/// Rounds like JavaScript's `Math.round`: halves go up. The clock's now has
/// seconds, so halves happen.
int _minutes(Duration duration) =>
    (duration.inMicroseconds / Duration.microsecondsPerMinute + 0.5).floor();
