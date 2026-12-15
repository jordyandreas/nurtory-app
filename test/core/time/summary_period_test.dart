import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/time/summary_period.dart';

void main() {
  final today = DateTime(2026, 12, 15, 9, 30);
  final chosenDay = DateTime(2026, 12, 10);

  List<DateTime> daysOf(SummaryPeriod period) =>
      period.days(chosenDay: chosenDay, today: today);

  test('the chosen day covers only that day', () {
    expect(daysOf(const ChosenDay()), [DateTime(2026, 12, 10)]);
  });

  test('the last 7 days end today, oldest first', () {
    expect(daysOf(const LastDays(7)), [
      for (var day = 9; day <= 15; day++) DateTime(2026, 12, day),
    ]);
  });

  test('the last 30 days cross into the previous month', () {
    final days = daysOf(const LastDays(30));

    expect(days, hasLength(30));
    expect(days.first, DateTime(2026, 11, 16));
    expect(days.last, DateTime(2026, 12, 15));
  });

  // Only fails in a time zone that changes its clock, for example with
  // TZ=America/New_York, where the clock goes back on November 1, 2026.
  test('each day starts at midnight across a daylight saving change', () {
    final days = const LastDays(7)
        .days(chosenDay: chosenDay, today: DateTime(2026, 11, 4, 9, 30));

    expect(days, [
      for (var day = 29; day <= 31; day++) DateTime(2026, 10, day),
      for (var day = 1; day <= 4; day++) DateTime(2026, 11, day),
    ]);
  });

  test('a date span includes both ends, whatever the order', () {
    final expected = [
      DateTime(2026, 12, 2),
      DateTime(2026, 12, 3),
      DateTime(2026, 12, 4),
    ];

    expect(
      daysOf(DateSpan(DateTime(2026, 12, 2), DateTime(2026, 12, 4))),
      expected,
    );
    expect(
      daysOf(DateSpan(DateTime(2026, 12, 4, 23, 59), DateTime(2026, 12, 2))),
      expected,
    );
  });

  test('a date span of one day', () {
    expect(daysOf(DateSpan(DateTime(2026, 12, 6), DateTime(2026, 12, 6))), [
      DateTime(2026, 12, 6),
    ]);
  });

  test('periods with the same days are equal', () {
    expect(const LastDays(7), const LastDays(7));
    expect(const LastDays(7), isNot(const LastDays(30)));
    expect(
      DateSpan(DateTime(2026, 12, 4), DateTime(2026, 12, 2, 8)),
      DateSpan(DateTime(2026, 12, 2), DateTime(2026, 12, 4)),
    );
  });
}
