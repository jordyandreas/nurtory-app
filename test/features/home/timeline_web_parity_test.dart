import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/home/domain/day_timeline.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';

typedef _Json = Map<String, dynamic>;

/// Compares with the order of the web app's own Home timeline.
/// See tool/web_fixtures/README.md.
void main() {
  final fixture = jsonDecode(
    File('test/fixtures/timeline.json').readAsStringSync(),
  ) as _Json;
  LogTime at(_Json json) =>
      LogTime(json['date'] as String, json['time'] as String);
  List<_Json> rows(_Json item, String key) => (item[key] as List).cast<_Json>();

  group('the Home timeline matches the web app:', () {
    for (final item in (fixture['timelines'] as List).cast<_Json>()) {
      test(item['name'] as String, () {
        final timeline = dayTimeline(
          date: item['date'] as String,
          feeds: [
            for (final json in rows(item, 'feeds'))
              FeedEntry.bottle(
                id: json['id'] as String,
                loggedAt: at(json),
                milk: BottleMilk.formula,
                amountMl: json['amountMl'] as int,
              ),
          ],
          pumps: [
            for (final json in rows(item, 'pumps'))
              PumpEntry(
                id: json['id'] as String,
                loggedAt: at(json),
                amountMl: json['amountMl'] as int,
              ),
          ],
          sleeps: [
            for (final json in rows(item, 'sleeps'))
              SleepEntry(
                id: json['id'] as String,
                loggedAt: at(json),
                kind: SleepKind.values.byName(json['kind'] as String),
              ),
          ],
        );

        expect([
          for (final row in timeline) '${row.kind.name}-${row.id}',
        ], item['ids']);
      });
    }
  });
}
