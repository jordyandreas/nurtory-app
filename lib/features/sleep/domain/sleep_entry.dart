import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nurtory/core/logs/log_time.dart';

part 'sleep_entry.freezed.dart';

enum SleepKind {
  /// The baby fell asleep.
  sleep,

  /// The baby woke up.
  wake,
}

/// One moment, not a whole sleep: the baby fell asleep, or woke up. Either can
/// be logged without the other, like in the web app. How long a sleep lasted
/// comes from pairing a wake with the sleep before it.
@freezed
abstract class SleepEntry with _$SleepEntry {
  const factory({
    required String id,
    required LogTime loggedAt,
    required SleepKind kind,
  }) = _SleepEntry;
}
