import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// Dates, times, and numbers written the way the web app writes them.
class AppFormats {
  new(String languageCode)
    : _time = DateFormat(
        languageCode == 'en' ? 'h:mm a' : 'HH:mm',
        languageCode,
      ),
      _date = DateFormat(
        languageCode == 'en' ? 'MMMM d, yyyy' : 'd MMMM yyyy',
        languageCode,
      ),
      _shortDate = DateFormat(
        languageCode == 'en' ? 'MMM d, yyyy' : 'd MMM yyyy',
        languageCode,
      ),
      _number = NumberFormat.decimalPattern(languageCode);

  final DateFormat _time;
  final DateFormat _date;
  final DateFormat _shortDate;
  final NumberFormat _number;

  /// `16:23` in Indonesian, `4:23 PM` in English.
  String time(DateTime value) => _time.format(value);

  /// `15 Januari 2026` in Indonesian, `January 15, 2026` in English.
  String date(DateTime value) => _date.format(value);

  /// `15 Jan 2026` in Indonesian, `Jan 15, 2026` in English.
  String shortDate(DateTime value) => _shortDate.format(value);

  /// `4,5` in Indonesian, `4.5` in English.
  String number(num value) => _number.format(value);
}

extension AppFormatsContext on BuildContext {
  AppFormats get formats =>
      AppFormats(Localizations.localeOf(this).languageCode);
}
