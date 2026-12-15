import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/widgets/chart_scale.dart';

void main() {
  group('ticks', () {
    test('an empty chart still has a scale', () {
      expect(chartTicks(0), [0, 1]);
      expect(chartTicks(1), [0, 1]);
    });

    test('small numbers get every step', () {
      expect(chartTicks(2), [0, 1, 2]);
    });

    test('larger numbers get zero, the middle and the top', () {
      expect(chartTicks(4), [0, 2, 4]);
      expect(chartTicks(9), [0, 5, 9]);
      expect(chartTicks(12), [0, 6, 12]);
    });

    test('three is the smallest with a rounded middle', () {
      expect(chartTicks(3), [0, 2, 3]);
    });
  });

  group('anchors', () {
    test('a few days get a date each', () {
      expect(chartAnchors(1), [0]);
      expect(chartAnchors(3), [0, 1, 2]);
      expect(chartAnchors(5), [0, 1, 2, 3, 4]);
    });

    test('a week gets five dates, first and last included', () {
      expect(chartAnchors(7), [0, 2, 3, 5, 6]);
    });

    test('30 days get five dates spread evenly', () {
      expect(chartAnchors(30), [0, 7, 15, 22, 29]);
    });
  });

  group('nearest point', () {
    double nearest(double x) =>
        nearestPoint(x, count: 7, start: 40, end: 340).toDouble();

    test('a tap goes to the closest day', () {
      // The points are 50 apart: 40, 90, 140, ...
      expect(nearest(40), 0);
      expect(nearest(64), 0);
      expect(nearest(66), 1);
      expect(nearest(340), 6);
    });

    test('a tap beside the chart goes to the day at that end', () {
      expect(nearest(0), 0);
      expect(nearest(400), 6);
    });

    test('one point is always the one', () {
      expect(nearestPoint(300, count: 1, start: 40, end: 340), 0);
    });
  });
}
