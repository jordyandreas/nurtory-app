import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/logs/bottle_presets.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/logs/session_intervals.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/feed/domain/feed_summary.dart';

typedef _Json = Map<String, dynamic>;

/// Compares with results from the web app's own code.
/// See tool/web_fixtures/README.md.
void main() {
  final fixture =
      jsonDecode(File('test/fixtures/feed.json').readAsStringSync()) as _Json;

  FeedEntry toEntry(_Json json) {
    final id = json['id'] as String;
    final loggedAt = LogTime(json['date'] as String, json['time'] as String);
    final side = json['side'] as String?;
    return switch (json['kind']) {
      'breast' => FeedEntry.nursing(
        id: id,
        loggedAt: loggedAt,
        side: side == null ? null : FeedSide.values.byName(side),
        minutes: json['durationMin'] as int?,
      ),
      final kind => FeedEntry.bottle(
        id: id,
        loggedAt: loggedAt,
        milk: kind == 'formula' ? BottleMilk.formula : BottleMilk.breastMilk,
        amountMl: json['amountMl'] as int?,
      ),
    };
  }

  group('feeds match the web app:', () {
    for (final item in (fixture['feeds'] as List).cast<_Json>()) {
      test(item['name'] as String, () {
        final entries = [
          for (final json in (item['entries'] as List).cast<_Json>())
            toEntry(json),
        ];

        final summary = FeedSummary.of(entries);
        expect({
          'count': summary.count,
          'ml': summary.totalMl,
          'avgMl': summary.averageMl,
          'nursingMin': summary.nursingMinutes,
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

        expect(latestFeed(entries)?.id, item['latestId']);
      });
    }
  });

  test('bottle presets match the web app', () {
    for (final item in (fixture['presets'] as List).cast<_Json>()) {
      final saved = (item['saved'] as List?)?.cast<num>();

      expect(
        BottlePresets.normalize(saved),
        item['normalized'],
        reason: '$saved',
      );
    }
  });
}
