import 'package:nurtory/core/format/log_texts.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_timeline.dart';
import 'package:nurtory/l10n/l10n.dart';

extension SleepTexts on AppLocalizations {
  /// `Tidur` or `Bangun`.
  String sleepMoment(SleepKind kind) => switch (kind) {
    SleepKind.sleep => sleepMomentSleep,
    SleepKind.wake => sleepMomentWake,
  };

  /// What WhatsApp gets, the same as the web app's text: the moment, and for
  /// a wake with a sleep before it, how long the baby slept. [entries] may
  /// still hold the moment as it was before a change.
  String sleepShareText(SleepEntry entry, List<SleepEntry> entries) {
    // The web writes the stored time, so it is 24-hour in every language.
    final heading = '${sleepMoment(entry.kind)} · ${entry.loggedAt.time}';
    final minutes = SleepTimeline([
      entry,
      ...entries.where((other) => other.id != entry.id),
    ]).durations[entry.id];
    if (minutes == null) return heading;
    return '$heading\n'
        '${sleepDurationPreview(duration(Duration(minutes: minutes)))}';
  }
}
