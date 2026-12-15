import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/time/calendar.dart';

void main() {
  test('counts calendar days, not blocks of 24 hours', () {
    final late = DateTime(2026, 12, 13, 23, 55);
    final early = DateTime(2026, 12, 14, 0, 5);

    expect(daysBetween(late, early), 1);
    expect(daysBetween(early, late), -1);
    expect(daysBetween(early, DateTime(2026, 12, 14, 23)), 0);
    expect(daysBetween(DateTime(2026, 2, 28), DateTime(2026, 3)), 1);
  });

  test('adds days across months and years', () {
    expect(addDays(DateTime(2026, 12, 31), 1), DateTime(2027));
    expect(addDays(DateTime(2026, 3), -1), DateTime(2026, 2, 28));
  });

  test('every day follows the one before, also when the clock changes', () {
    var day = DateTime(2026);
    for (var i = 0; i < 365; i++) {
      final next = addDays(day, 1);
      expect(next, dayOf(next));
      expect(daysBetween(day, next), 1);
      day = next;
    }
    expect(day, DateTime(2027));
  });
}
