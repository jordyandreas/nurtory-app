import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/pump/domain/pump_rules.dart';
import 'package:nurtory/features/pump/domain/pump_summary.dart';

void main() {
  group('an amount', () {
    for (final (input, expected) in [
      ('0', 0),
      (' 90 ', 90),
      ('2000', 2000),
      ('2001', null),
      ('-1', null),
      ('+5', null),
      ('9.5', null),
      ('0x10', null),
      ('', null),
    ]) {
      test('"$input" gives $expected', () {
        expect(PumpRules.parseAmount(input), expected);
      });
    }
  });

  group('a summary', () {
    test('of nothing has no average', () {
      expect(PumpSummary.of(const []), const PumpSummary(count: 0, totalMl: 0));
    });

    test('counts a session of 0 ml in the average', () {
      expect(
        PumpSummary.of([pump('a', 0), pump('b', 91)]),
        const PumpSummary(count: 2, totalMl: 91, averageMl: 46),
      );
    });
  });

  test('the newest session wins, and the first of one minute', () {
    expect(
      latestPump([
        pump('new', 60),
        pump('old', 90),
        pump('earlier', 90, '07:00'),
      ])?.id,
      'new',
    );
    expect(latestPump(const []), isNull);
  });
}

PumpEntry pump(String id, int amountMl, [String time = '08:00']) => PumpEntry(
  id: id,
  loggedAt: LogTime('2026-12-14', time),
  amountMl: amountMl,
);
