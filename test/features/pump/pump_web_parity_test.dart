import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/logs/session_intervals.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/pump/domain/pump_summary.dart';

typedef _Json = Map<String, dynamic>;

/// Compares with results from the web app's own code.
/// See tool/web_fixtures/README.md.
void main() {
  final fixture =
      jsonDecode(File('test/fixtures/pump.json').readAsStringSync()) as _Json;

  group('pumps match the web app:', () {
    for (final item in (fixture['pumps'] as List).cast<_Json>()) {
      test(item['name'] as String, () {
        final entries = [
          for (final json in (item['entries'] as List).cast<_Json>())
            PumpEntry(
              id: json['id'] as String,
              loggedAt: LogTime(json['date'] as String, json['time'] as String),
              amountMl: json['amountMl'] as int,
            ),
        ];

        final summary = PumpSummary.of(entries);
        expect({
          'count': summary.count,
          'ml': summary.totalMl,
          'avgMl': summary.averageMl,
        }, item['summary']);

        final intervals = SessionIntervals.between(
          entries.map((entry) => entry.loggedAt),
        );
        expect(
          intervals == null
              ? null
              : {
                  'average': intervals.average.inMinutes,
                  'shortest': intervals.shortest.inMinutes,
                  'longest': intervals.longest.inMinutes,
                },
          item['intervals'],
        );

        expect(latestPump(entries)?.id, item['latestId']);
      });
    }
  });
}
