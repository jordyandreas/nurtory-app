import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_timeline.dart';

typedef _Json = Map<String, dynamic>;

/// Compares with results from the web app's own code.
/// See tool/web_fixtures/README.md.
void main() {
  final fixture =
      jsonDecode(File('test/fixtures/sleep.json').readAsStringSync()) as _Json;

  Map<String, int> sorted(Map<String, int> map) => {
    for (final key in map.keys.toList()..sort()) key: map[key]!,
  };

  group('sleep matches the web app:', () {
    for (final item in (fixture['lists'] as List).cast<_Json>()) {
      test(item['name'] as String, () {
        final entries = [
          for (final json in (item['entries'] as List).cast<_Json>())
            SleepEntry(
              id: json['id'] as String,
              loggedAt: LogTime(json['date'] as String, json['time'] as String),
              kind: SleepKind.values.byName(json['kind'] as String),
            ),
        ];
        final timeline = SleepTimeline(entries);

        expect(sorted(timeline.durations), item['durations']);
        expect(sorted(timeline.minutesByDay), item['minutesByDay']);
        final rows = timeline.rowMinutes;
        expect({
          'untilMidnight': sorted(rows.untilMidnight),
          'onWakeDay': sorted(rows.onWakeDay),
          'crossedMidnight': rows.crossedMidnight.toList()..sort(),
        }, item['rows']);

        for (final range in (item['ranges'] as List).cast<_Json>()) {
          final from = range['from'] as String;
          final to = range['to'] as String;
          final sessions = timeline.sleepsBetween(from, to);
          final summary = SleepSummary.of(sessions);
          expect(
            {
              'sessions': sessions,
              'summary': {
                'count': summary.count,
                'total': summary.totalMinutes,
                'longest': summary.longestMinutes,
                'average': summary.averageMinutes,
              },
              'awake': timeline.awakeBetween(from, to),
            },
            {
              'sessions': range['sessions'],
              'summary': range['summary'],
              'awake': range['awake'],
            },
            reason: '$from to $to',
          );
        }

        final active = timeline.activeSleep;
        expect(active?.id, item['activeId']);
        for (final at in (item['nows'] as List).cast<_Json>()) {
          final now = DateTime.parse(at['now'] as String);
          expect(
            {
              'elapsed': active == null
                  ? null
                  : SleepTimeline.elapsedSince(active, now),
              'ongoingSleep': [
                for (final day in _days) timeline.ongoingSleepOn(day, now),
              ],
              'ongoingAwake': [
                for (final day in _days) timeline.ongoingAwakeOn(day, now),
              ],
            },
            {
              'elapsed': at['elapsed'],
              'ongoingSleep': at['ongoingSleep'],
              'ongoingAwake': at['ongoingAwake'],
            },
            reason: 'at ${at['now']}',
          );
        }
      });
    }
  });
}

const _days = ['2026-01-11', '2026-01-12', '2026-01-13'];
