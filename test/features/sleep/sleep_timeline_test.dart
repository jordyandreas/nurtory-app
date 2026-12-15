import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_timeline.dart';

SleepEntry _sleep(String id, String date, String time) =>
    SleepEntry(id: id, loggedAt: LogTime(date, time), kind: SleepKind.sleep);

SleepEntry _wake(String id, String date, String time) =>
    SleepEntry(id: id, loggedAt: LogTime(date, time), kind: SleepKind.wake);

void main() {
  group('pairs', () {
    test('a wake pairs with the latest sleep before it', () {
      final timeline = SleepTimeline([
        _wake('w2', '2026-01-11', '18:00'),
        _wake('w1', '2026-01-11', '15:00'),
        _sleep('s2', '2026-01-11', '14:00'),
        _sleep('s1', '2026-01-11', '12:00'),
      ]);

      expect(timeline.durations, {'w1': 60});
    });

    test('moments of the same minute keep the order they were saved', () {
      // The list is newest first: the wake was saved after the second sleep.
      final timeline = SleepTimeline([
        _wake('w', '2026-01-11', '08:00'),
        _sleep('s2', '2026-01-11', '08:00'),
        _sleep('s1', '2026-01-11', '07:00'),
      ]);

      expect(timeline.durations, isEmpty);
    });

    test('a pair counts up to exactly 24 hours', () {
      SleepTimeline pair(String wakeTime) => SleepTimeline([
        _wake('w', '2026-01-12', wakeTime),
        _sleep('s', '2026-01-11', '08:00'),
      ]);

      expect(pair('08:00').durations, {'w': 24 * 60});
      expect(pair('08:01').durations, isEmpty);
    });

    test('awake time runs from a wake to the next sleep', () {
      final timeline = SleepTimeline([
        _sleep('s', '2026-01-11', '13:00'),
        _wake('w', '2026-01-11', '10:30'),
      ]);

      expect(timeline.awakeBetween('2026-01-11', '2026-01-11'), 150);
      expect(timeline.sleepsBetween('2026-01-11', '2026-01-11'), isEmpty);
    });
  });

  group('midnight', () {
    final night = SleepTimeline([
      _wake('w', '2026-01-12', '06:15'),
      _sleep('s', '2026-01-11', '20:45'),
    ]);

    test('a night counts toward both days', () {
      expect(night.minutesByDay, {'2026-01-11': 195, '2026-01-12': 375});
    });

    test('each history row shows its own day', () {
      final rows = night.rowMinutes;
      expect(rows.untilMidnight, {'s': 195});
      expect(rows.onWakeDay, {'w': 375});
      expect(rows.crossedMidnight, {'w'});
    });

    test('a period cuts the night at its edge', () {
      expect(night.sleepsBetween('2026-01-11', '2026-01-11'), [195]);
      expect(night.sleepsBetween('2026-01-12', '2026-01-12'), [375]);
      expect(night.sleepsBetween('2026-01-11', '2026-01-12'), [570]);
      expect(night.sleepsBetween('2026-01-13', '2026-01-13'), isEmpty);
    });

    test('a running sleep is split at midnight too', () {
      final asleep = SleepTimeline([_sleep('s', '2026-01-11', '22:00')]);
      final now = DateTime(2026, 1, 12, 1, 30);

      expect(asleep.ongoingSleepOn('2026-01-11', now), 120);
      expect(asleep.ongoingSleepOn('2026-01-12', now), 90);
      expect(asleep.ongoingAwakeOn('2026-01-12', now), 0);
    });
  });

  group('a forgotten moment', () {
    final asleep = SleepTimeline([
      _sleep('s', '2026-01-11', '20:00'),
      _wake('w', '2026-01-11', '19:00'),
    ]);

    test('a sleep is active until a wake comes after it', () {
      expect(asleep.activeSleep?.id, 's');
      expect(
        SleepTimeline([
          _wake('w', '2026-01-11', '21:00'),
          ...asleep.sleeps.map((pair) => pair.start),
        ]).activeSleep,
        isNull,
      );
    });

    test('after 14 hours the wake was likely forgotten', () {
      expect(asleep.forgotWake(DateTime(2026, 1, 12, 9, 59)), isFalse);
      expect(asleep.forgotWake(DateTime(2026, 1, 12, 10)), isTrue);
      expect(asleep.ongoingSleepOn('2026-01-12', DateTime(2026, 1, 12, 10)), 0);
    });

    test('the same goes for a sleep that was not logged', () {
      final awake = SleepTimeline([_wake('w', '2026-01-11', '07:00')]);

      expect(
        awake.ongoingAwakeOn('2026-01-11', DateTime(2026, 1, 11, 20)),
        780,
      );
      expect(awake.ongoingAwakeOn('2026-01-11', DateTime(2026, 1, 11, 21)), 0);
      expect(awake.forgotWake(DateTime(2026, 1, 12)), isFalse);
    });

    test('elapsed time rounds half minutes up and never goes below 0', () {
      final sleep = _sleep('s', '2026-01-11', '20:00');

      expect(
        SleepTimeline.elapsedSince(sleep, DateTime(2026, 1, 11, 20, 1, 30)),
        2,
      );
      expect(
        SleepTimeline.elapsedSince(sleep, DateTime(2026, 1, 11, 20, 1, 29)),
        1,
      );
      expect(SleepTimeline.elapsedSince(sleep, DateTime(2026, 1, 11, 19)), 0);
    });
  });

  group('summary', () {
    test('no sleep gives zeros, as on the web', () {
      expect(
        SleepSummary.of([]),
        const SleepSummary(
          count: 0,
          totalMinutes: 0,
          longestMinutes: 0,
          averageMinutes: 0,
        ),
      );
    });

    test('the average rounds halves up', () {
      expect(
        SleepSummary.of([60, 91]),
        const SleepSummary(
          count: 2,
          totalMinutes: 151,
          longestMinutes: 91,
          averageMinutes: 76,
        ),
      );
    });
  });

  // The clock moves on these nights in New York. CI runs this file again with
  // TZ=America/New_York; in a zone without summer time the group is skipped.
  final movesClock =
      DateTime(2026, 3, 7).timeZoneOffset !=
          DateTime(2026, 3, 9).timeZoneOffset &&
      DateTime(2026, 10, 31).timeZoneOffset !=
          DateTime(2026, 11, 2).timeZoneOffset;
  final skipSummerTime = movesClock ? null : _needsSummerTime;

  group('summer time', skip: skipSummerTime, () {
    test('a night when the clock goes forward is an hour shorter', () {
      final night = SleepTimeline([
        _wake('w', '2026-03-08', '06:00'),
        _sleep('s', '2026-03-07', '22:00'),
      ]);

      expect(night.durations, {'w': 7 * 60});
      expect(night.minutesByDay, {'2026-03-07': 120, '2026-03-08': 300});
      expect(night.rowMinutes.onWakeDay, {'w': 300});
    });

    test('a night when the clock goes back is an hour longer', () {
      final night = SleepTimeline([
        _wake('w', '2026-11-01', '03:00'),
        _sleep('s', '2026-11-01', '00:00'),
      ]);

      expect(night.durations, {'w': 4 * 60});
      expect(night.sleepsBetween('2026-11-01', '2026-11-01'), [240]);
    });

    test('24 hours on the clock that night are 25 real hours', () {
      final day = SleepTimeline([
        _wake('w', '2026-11-01', '20:00'),
        _sleep('s', '2026-10-31', '20:00'),
      ]);

      expect(day.durations, isEmpty);
    });

    test('midnight after the short day is found by date, not 24 hours', () {
      final night = SleepTimeline([
        _wake('w', '2026-03-09', '06:00'),
        _sleep('s', '2026-03-08', '22:00'),
      ]);

      expect(night.minutesByDay, {'2026-03-08': 120, '2026-03-09': 360});
      expect(night.rowMinutes.untilMidnight, {'s': 120});
    });

    test('midnight after the long day is found by date, not 24 hours', () {
      final night = SleepTimeline([
        _wake('w', '2026-11-02', '06:00'),
        _sleep('s', '2026-11-01', '22:00'),
      ]);

      expect(night.minutesByDay, {'2026-11-01': 120, '2026-11-02': 360});
      expect(night.sleepsBetween('2026-11-01', '2026-11-01'), [120]);
    });

    test('a whole day of sleep fills the short day', () {
      final asleep = SleepTimeline([_sleep('s', '2026-03-07', '23:00')]);
      final now = DateTime(2026, 3, 8, 12);

      expect(asleep.ongoingSleepOn('2026-03-07', now), 60);
      expect(asleep.ongoingSleepOn('2026-03-08', now), 11 * 60);
    });
  });
}

const _needsSummerTime = 'needs a zone like TZ=America/New_York';
