import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';
import 'package:nurtory/features/sleep/presentation/sleep_texts.dart';
import 'package:nurtory/l10n/generated/app_localizations_en.dart';
import 'package:nurtory/l10n/generated/app_localizations_id.dart';

SleepEntry _moment(String id, String time, SleepKind kind) =>
    SleepEntry(id: id, loggedAt: LogTime('2026-12-14', time), kind: kind);

void main() {
  final id = AppLocalizationsId();
  final nap = _moment('nap', '13:00', SleepKind.sleep);

  test('a sleep only says when', () {
    expect(id.sleepShareText(nap, [nap]), 'Tidur · 13:00');
  });

  test('a wake adds how long the baby slept, like the web', () {
    final wake = _moment('wake', '15:05', SleepKind.wake);

    expect(
      id.sleepShareText(wake, [wake, nap]),
      'Bangun · 15:05\nDurasi tidur: 2j 5m',
    );
    expect(
      AppLocalizationsEn().sleepShareText(wake, [wake, nap]),
      'Woke up · 15:05\nSlept for 2h 5m',
    );
  });

  test('the moment counts as changed, even when the list is older', () {
    final changed = _moment('later', '15:00', SleepKind.wake);
    final before = _moment('later', '15:00', SleepKind.sleep);

    expect(
      id.sleepShareText(changed, [before, nap]),
      'Bangun · 15:00\nDurasi tidur: 2j',
    );
  });

  test('a wake without a sleep before it has no duration', () {
    final wake = _moment('wake', '15:05', SleepKind.wake);

    expect(id.sleepShareText(wake, [wake]), 'Bangun · 15:05');
  });
}
