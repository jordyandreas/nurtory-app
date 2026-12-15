import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nurtory/core/logs/log_time.dart';

part 'pump_entry.freezed.dart';

/// One pumping session of the mother. What the baby drank is a feed instead.
@freezed
abstract class PumpEntry with _$PumpEntry {
  const factory({
    required String id,
    required LogTime loggedAt,

    /// 0 is allowed: a session can give nothing, and it still counts.
    required int amountMl,
  }) = _PumpEntry;
}
