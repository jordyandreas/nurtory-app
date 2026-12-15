import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';

part 'pump_summary.freezed.dart';

@freezed
abstract class PumpSummary with _$PumpSummary {
  const factory({
    required int count,
    required int totalMl,

    /// Per session. Null without any session, which is not the same as 0 ml.
    int? averageMl,
  }) = _PumpSummary;

  factory of(Iterable<PumpEntry> entries) {
    var count = 0;
    var totalMl = 0;
    for (final entry in entries) {
      count++;
      totalMl += entry.amountMl;
    }
    return PumpSummary(
      count: count,
      totalMl: totalMl,
      averageMl: count == 0 ? null : (totalMl / count).round(),
    );
  }
}

/// The newest session. See [latestLog].
PumpEntry? latestPump(Iterable<PumpEntry> entries) =>
    latestLog(entries, (entry) => entry.loggedAt);
