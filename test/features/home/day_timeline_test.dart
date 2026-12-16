import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/home/domain/day_timeline.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';

void main() {
  FeedEntry feed(String id, String date, String time) => FeedEntry.bottle(
    id: id,
    loggedAt: LogTime(date, time),
    milk: BottleMilk.formula,
    amountMl: 90,
  );
  PumpEntry pump(String id, String date, String time) =>
      PumpEntry(id: id, loggedAt: LogTime(date, time), amountMl: 60);
  SleepEntry sleep(String id, String date, String time) =>
      SleepEntry(id: id, loggedAt: LogTime(date, time), kind: SleepKind.sleep);

  test('only has the logs of the day, newest first', () {
    final timeline = dayTimeline(
      date: '2026-12-14',
      feeds: [
        feed('f1', '2026-12-14', '08:00'),
        feed('f0', '2026-12-13', '23:00'),
      ],
      pumps: [pump('p1', '2026-12-14', '10:00')],
      sleeps: [
        sleep('s1', '2026-12-14', '09:00'),
        sleep('s2', '2026-12-15', '01:00'),
      ],
    );

    expect([for (final item in timeline) item.id], ['p1', 's1', 'f1']);
    expect(timeline.first, isA<PumpItem>());
    expect(timeline.last.kind, TimelineKind.feed);
  });

  test('the dates of every kind are marked', () {
    expect(
      loggedDates(
        feeds: [feed('f', '2026-12-12', '08:00')],
        pumps: [pump('p', '2026-12-13', '08:00')],
        sleeps: [sleep('s', '2026-12-14', '08:00')],
      ),
      {'2026-12-12', '2026-12-13', '2026-12-14'},
    );
  });
}
