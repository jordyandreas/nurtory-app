import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/time/calendar.dart';
import 'package:nurtory/l10n/l10n.dart';

/// Texts that every kind of log shares.
extension LogTexts on AppLocalizations {
  /// `45m`, `2h`, or `2h 5m`.
  String duration(Duration value) {
    final hours = '${value.inHours}';
    final minutes = value.inMinutes.remainder(60);
    if (value.inHours == 0) return durationMinutes('$minutes');
    if (minutes == 0) return durationHours(hours);
    return durationHoursMinutes(hours, '$minutes');
  }

  /// When something was last logged. `ago` is only there for today. Further
  /// back, the day already says enough.
  ({String time, String? ago}) lastLogged(
    LogTime loggedAt, {
    required DateTime now,
    required AppFormats formats,
  }) {
    final logged = loggedAt.toDateTime();
    final time = formats.time(logged);
    switch (daysBetween(logged, now)) {
      case 0:
        final elapsed = now.difference(logged);
        return (
          time: time,
          // A log can be set a little ahead of the clock.
          ago: logAgo(duration(elapsed.isNegative ? Duration.zero : elapsed)),
        );
      case 1:
        return (time: logYesterday(time), ago: null);
      case final days when days > 1:
        return (time: logDaysAgo('$days', time), ago: null);
      default:
        return (time: '${formats.shortDate(logged)}, $time', ago: null);
    }
  }
}
