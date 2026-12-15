import 'package:meta/meta.dart';
import 'package:nurtory/core/time/calendar.dart';

/// The days that a summary covers.
@immutable
sealed class SummaryPeriod {
  const new();

  /// Oldest first. [chosenDay] is the day picked in the history, and [today]
  /// comes from the clock, so a screen left open overnight moves along.
  List<DateTime> days({required DateTime chosenDay, required DateTime today});
}

/// The day picked in the history.
final class ChosenDay extends SummaryPeriod {
  const new();

  @override
  List<DateTime> days({required DateTime chosenDay, required DateTime today}) =>
      [dayOf(chosenDay)];

  @override
  bool operator ==(Object other) => other is ChosenDay;

  @override
  int get hashCode => (ChosenDay).hashCode;
}

/// The last [count] days, today included.
final class LastDays extends SummaryPeriod {
  const new(this.count) : assert(count > 0, 'A period has at least a day');

  final int count;

  @override
  List<DateTime> days({required DateTime chosenDay, required DateTime today}) {
    final first = addDays(dayOf(today), 1 - count);
    return [for (var i = 0; i < count; i++) addDays(first, i)];
  }

  @override
  bool operator ==(Object other) => other is LastDays && other.count == count;

  @override
  int get hashCode => Object.hash(LastDays, count);
}

/// Every day from [from] to [to], both included.
final class DateSpan extends SummaryPeriod {
  /// The order of [a] and [b] doesn't matter, and their time of day is
  /// ignored.
  factory(DateTime a, DateTime b) {
    final (from, to) = (dayOf(a), dayOf(b));
    return from.isAfter(to) ? DateSpan._(to, from) : DateSpan._(from, to);
  }

  const new _(this.from, this.to);

  final DateTime from;
  final DateTime to;

  @override
  List<DateTime> days({required DateTime chosenDay, required DateTime today}) =>
      [for (var i = 0; i <= daysBetween(from, to); i++) addDays(from, i)];

  @override
  bool operator ==(Object other) =>
      other is DateSpan && other.from == from && other.to == to;

  @override
  int get hashCode => Object.hash(from, to);
}
