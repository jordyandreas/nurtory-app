import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/time/summary_period.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/l10n/l10n.dart';

extension PumpTexts on AppLocalizations {
  /// What WhatsApp gets, laid out like the web app's text.
  String pumpShareText(PumpEntry entry, AppFormats formats) => [
    '$navPump · ${formats.time(entry.loggedAt.toDateTime())}',
    pumpAmount(entry, formats),
  ].join('\n');

  /// What the number of sessions in a summary counts, the same as in the web
  /// app: `sesi hari ini` or `sesi dalam 7 hari terakhir`.
  String pumpCount(
    SummaryPeriod period, {
    required DateTime chosenDay,
    required DateTime today,
    required AppFormats formats,
  }) => switch (period) {
    ChosenDay() when chosenDay == today => pumpCountToday,
    ChosenDay() => pumpCountOnDay(formats.shortDate(chosenDay)),
    LastDays(:final count) => pumpCountLastDays(count),
    DateSpan(:final from, :final to) => pumpCountSpan(
      formats.dayMonth(from),
      formats.shortDate(to),
    ),
  };

  /// `90 ml`
  String pumpAmount(PumpEntry entry, AppFormats formats) =>
      feedAmount(formats.number(entry.amountMl));
}
