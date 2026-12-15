import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/home/domain/today_activity.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';

void main() {
  LogTime at(String date, String time) => LogTime(date, time);

  test('counts only the chosen day, with a night split at midnight', () {
    final activity = TodayActivity.of(
      date: '2026-12-14',
      feeds: [
        FeedEntry.bottle(
          id: 'a',
          loggedAt: at('2026-12-14', '08:00'),
          milk: BottleMilk.formula,
          amountMl: 90,
        ),
        FeedEntry.nursing(id: 'b', loggedAt: at('2026-12-14', '10:00')),
        FeedEntry.bottle(
          id: 'old',
          loggedAt: at('2026-12-13', '08:00'),
          milk: BottleMilk.formula,
          amountMl: 500,
        ),
      ],
      pumps: [
        PumpEntry(id: 'p', loggedAt: at('2026-12-14', '09:00'), amountMl: 0),
        PumpEntry(id: 'q', loggedAt: at('2026-12-14', '12:00'), amountMl: 120),
      ],
      sleeps: [
        SleepEntry(
          id: 'w',
          loggedAt: at('2026-12-14', '06:15'),
          kind: SleepKind.wake,
        ),
        SleepEntry(
          id: 's',
          loggedAt: at('2026-12-13', '20:45'),
          kind: SleepKind.sleep,
        ),
      ],
    );

    expect(
      activity,
      const TodayActivity(
        // Two feeds, two pumps, and the wake; the sleep was yesterday.
        logCount: 5,
        feedCount: 2,
        feedMl: 90,
        pumpCount: 2,
        pumpMl: 120,
        sleepMinutes: 375,
      ),
    );
  });

  test('an empty day is all zeros', () {
    expect(
      TodayActivity.of(
        date: '2026-12-14',
        feeds: const [],
        pumps: const [],
        sleeps: const [],
      ),
      const TodayActivity(
        logCount: 0,
        feedCount: 0,
        feedMl: 0,
        pumpCount: 0,
        pumpMl: 0,
        sleepMinutes: 0,
      ),
    );
  });

  test('the greeting changes at the same hours as the web', () {
    Greeting at(int hour, [int minute = 0]) =>
        Greeting.at(DateTime(2026, 12, 14, hour, minute));

    expect(at(4, 59), Greeting.night);
    expect(at(5), Greeting.morning);
    expect(at(11, 59), Greeting.morning);
    expect(at(12), Greeting.afternoon);
    expect(at(17), Greeting.evening);
    expect(at(20, 59), Greeting.evening);
    expect(at(21), Greeting.night);
    expect(at(0), Greeting.night);
  });
}
