import 'package:meta/meta.dart';

/// The wall-clock date and time of a log, exactly as the server stores it.
///
/// This is not a [DateTime] on purpose. A `DateTime` is a point in time, so it
/// would show another hour after a flight to another time zone. A feed logged
/// at 08:00 has to stay at 08:00.
@immutable
class LogTime implements Comparable<LogTime> {
  factory(String date, String time) {
    if (!_datePattern.hasMatch(date) || !_timePattern.hasMatch(time)) {
      throw FormatException('Not a log time', '$date $time');
    }
    final result = LogTime._(date, time);
    // DateTime turns 2026-02-30 into March 2, so compare with the input.
    if (LogTime.from(result.toDateTimeUtc()) != result) {
      throw FormatException('Not a real date', date);
    }
    return result;
  }

  factory from(DateTime value) {
    String pad(int number, [int width = 2]) =>
        number.toString().padLeft(width, '0');
    return LogTime._(
      '${pad(value.year, 4)}-${pad(value.month)}-${pad(value.day)}',
      '${pad(value.hour)}:${pad(value.minute)}',
    );
  }

  const new _(this.date, this.time);

  static final _datePattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');
  static final _timePattern = RegExp(r'^([01]\d|2[0-3]):[0-5]\d$');

  /// `yyyy-MM-dd`
  final String date;

  /// `HH:mm`
  final String time;

  /// The moment this was on the phone's clock, for durations and formatting.
  DateTime toDateTime() => DateTime.parse('$date $time');

  @visibleForTesting
  DateTime toDateTimeUtc() => DateTime.parse('$date ${time}Z');

  /// Both parts have a fixed width, so text order is time order.
  @override
  int compareTo(LogTime other) {
    final byDate = date.compareTo(other.date);
    return byDate != 0 ? byDate : time.compareTo(other.time);
  }

  @override
  bool operator ==(Object other) =>
      other is LogTime && other.date == date && other.time == time;

  @override
  int get hashCode => Object.hash(date, time);

  @override
  String toString() => '$date $time';
}

/// The newest of [entries]. When two share a minute, the one that comes first
/// wins, because lists are ordered with the last saved log first.
T? latestLog<T>(Iterable<T> entries, LogTime Function(T entry) loggedAt) {
  T? latest;
  LogTime? latestAt;
  for (final entry in entries) {
    final at = loggedAt(entry);
    if (latestAt == null || at.compareTo(latestAt) > 0) {
      latest = entry;
      latestAt = at;
    }
  }
  return latest;
}
