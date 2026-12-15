import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/format/log_texts.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/l10n/generated/app_localizations_en.dart';
import 'package:nurtory/l10n/generated/app_localizations_id.dart';

void main() {
  setUpAll(initializeDateFormatting);

  final id = AppLocalizationsId();
  final en = AppLocalizationsEn();

  test('writes durations like the web app', () {
    for (final (minutes, text) in [
      (0, '0m'),
      (59, '59m'),
      (60, '1j'),
      (125, '2j 5m'),
      (1500, '25j'),
    ]) {
      expect(id.duration(Duration(minutes: minutes)), text);
    }
    expect(en.duration(const Duration(minutes: 125)), '2h 5m');
  });

  test('says when something was last logged', () {
    final now = DateTime(2026, 12, 14, 16, 30);
    for (final (date, time, expected, ago) in [
      ('2026-12-14', '14:25', '14:25', '2j 5m lalu'),
      ('2026-12-14', '16:30', '16:30', '0m lalu'),
      // Set a little ahead of the clock.
      ('2026-12-14', '16:40', '16:40', '0m lalu'),
      ('2026-12-13', '23:55', 'Kemarin 23:55', null),
      ('2026-12-11', '08:00', '3 hari lalu · 08:00', null),
      ('2026-12-15', '08:00', '15 Des 2026, 08:00', null),
    ]) {
      expect(
        id.lastLogged(LogTime(date, time), now: now, formats: AppFormats('id')),
        (time: expected, ago: ago),
        reason: '$date $time',
      );
    }
  });
}
