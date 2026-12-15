import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:nurtory/core/format/app_formats.dart';

void main() {
  setUpAll(initializeDateFormatting);

  final afternoon = DateTime(2026, 1, 15, 16, 23);
  final midnight = DateTime(2026, 1, 15, 0, 5);

  test('Indonesian uses 24-hour time and a decimal comma', () {
    final formats = AppFormats('id');

    expect(formats.time(afternoon), '16:23');
    expect(formats.time(midnight), '00:05');
    expect(formats.date(afternoon), '15 Januari 2026');
    expect(formats.fullDate(afternoon), 'Kamis, 15 Januari 2026');
    expect(formats.weekday(afternoon), 'Kam');
    expect(formats.number(4.5), '4,5');
  });

  test('English uses AM/PM and a decimal point', () {
    final formats = AppFormats('en');

    expect(formats.time(afternoon), '4:23 PM');
    expect(formats.time(midnight), '12:05 AM');
    expect(formats.date(afternoon), 'January 15, 2026');
    expect(formats.fullDate(afternoon), 'Thursday, January 15, 2026');
    expect(formats.weekday(afternoon), 'Thu');
    expect(formats.number(4.5), '4.5');
  });
}
