import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/features/feed/domain/feed_rules.dart';

void main() {
  test('an amount is a whole number from 1 to 2000 ml', () {
    expect(FeedRules.parseAmount('0'), isNull);
    expect(FeedRules.parseAmount('1'), 1);
    expect(FeedRules.parseAmount(' 60 '), 60);
    expect(FeedRules.parseAmount('2000'), 2000);
    expect(FeedRules.parseAmount('2001'), isNull);
  });

  test('nursing lasts from 1 to 240 minutes', () {
    expect(FeedRules.parseMinutes('0'), isNull);
    expect(FeedRules.parseMinutes('1'), 1);
    expect(FeedRules.parseMinutes('240'), 240);
    expect(FeedRules.parseMinutes('241'), isNull);
  });

  test('anything but plain digits is refused', () {
    const inputs = ['', ' ', '-5', '+5', '0.4', '62,5', '0x10', '1e2', 'abc'];
    for (final input in [...inputs, '9' * 30]) {
      expect(FeedRules.parseAmount(input), isNull, reason: '"$input"');
    }
  });

  test('every shortcut can be saved', () {
    for (final minutes in FeedRules.minutePresets) {
      expect(FeedRules.parseMinutes('$minutes'), minutes);
    }
  });
}
