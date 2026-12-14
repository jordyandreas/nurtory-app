import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/logs/log_time.dart';

void main() {
  test('reads the parts of a DateTime', () {
    expect(
      LogTime.from(DateTime(2026, 1, 5, 7, 3, 59)),
      LogTime('2026-01-05', '07:03'),
    );
  });

  test('sorts by date, then by time', () {
    final times = [
      LogTime('2026-01-02', '00:05'),
      LogTime('2026-01-01', '23:59'),
      LogTime('2026-01-01', '08:00'),
    ]..sort();

    expect(times.map((time) => '$time'), [
      '2026-01-01 08:00',
      '2026-01-01 23:59',
      '2026-01-02 00:05',
    ]);
  });

  test('refuses values that are not a real date and time', () {
    for (final (date, time) in const [
      ('', ''),
      ('2026-1-5', '08:00'),
      ('2026-02-30', '08:00'),
      ('2026-13-01', '08:00'),
      ('2026-01-05', '24:00'),
      ('2026-01-05', '08:60'),
      ('2026-01-05', '08:00:00'),
    ]) {
      expect(
        () => LogTime(date, time),
        throwsFormatException,
        reason: '$date $time',
      );
    }
    expect(LogTime('2028-02-29', '00:00').date, '2028-02-29');
  });
}
