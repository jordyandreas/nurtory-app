import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';

/// The kinds of log on Home, in the order of the filter.
enum TimelineKind { feed, pump, sleep }

/// One log in the timeline of a day, whatever its kind.
sealed class TimelineItem {
  const new();

  TimelineKind get kind;
  String get id;
  LogTime get loggedAt;
}

final class FeedItem extends TimelineItem {
  const new(this.entry);

  final FeedEntry entry;

  @override
  TimelineKind get kind => TimelineKind.feed;
  @override
  String get id => entry.id;
  @override
  LogTime get loggedAt => entry.loggedAt;
}

final class PumpItem extends TimelineItem {
  const new(this.entry);

  final PumpEntry entry;

  @override
  TimelineKind get kind => TimelineKind.pump;
  @override
  String get id => entry.id;
  @override
  LogTime get loggedAt => entry.loggedAt;
}

final class SleepItem extends TimelineItem {
  const new(this.entry);

  final SleepEntry entry;

  @override
  TimelineKind get kind => TimelineKind.sleep;
  @override
  String get id => entry.id;
  @override
  LogTime get loggedAt => entry.loggedAt;
}

/// Every log of [date], newest first.
///
/// Logs of the same minute follow the web app, which sorts on
/// "kind-id" backwards, so both apps show them in one order.
List<TimelineItem> dayTimeline({
  required String date,
  required Iterable<FeedEntry> feeds,
  required Iterable<PumpEntry> pumps,
  required Iterable<SleepEntry> sleeps,
}) {
  final items = <TimelineItem>[
    for (final entry in feeds)
      if (entry.loggedAt.date == date) FeedItem(entry),
    for (final entry in pumps)
      if (entry.loggedAt.date == date) PumpItem(entry),
    for (final entry in sleeps)
      if (entry.loggedAt.date == date) SleepItem(entry),
  ];
  String key(TimelineItem item) => '${item.kind.name}-${item.id}';
  return items..sort((a, b) {
    final byTime = b.loggedAt.time.compareTo(a.loggedAt.time);
    return byTime != 0 ? byTime : key(b).compareTo(key(a));
  });
}

/// The dates that have a log of any kind, for the marks in the day strip.
Set<String> loggedDates({
  required Iterable<FeedEntry> feeds,
  required Iterable<PumpEntry> pumps,
  required Iterable<SleepEntry> sleeps,
}) => {
  for (final entry in feeds) entry.loggedAt.date,
  for (final entry in pumps) entry.loggedAt.date,
  for (final entry in sleeps) entry.loggedAt.date,
};
