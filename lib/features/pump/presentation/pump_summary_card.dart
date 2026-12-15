import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/widgets/log_screen.dart';
import 'package:nurtory/core/widgets/stat_tile.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/pump/domain/pump_summary.dart';
import 'package:nurtory/l10n/l10n.dart';

/// Totals for the sessions of a period, with [picker] to choose the period.
class PumpSummaryCard extends StatelessWidget {
  const new(
    this.entries, {
    required this.countLabel,
    required this.picker,
    this.chart,
    super.key,
  });

  /// The sessions in the period.
  final List<PumpEntry> entries;

  /// Says what was counted, for example "sesi hari ini".
  final String countLabel;
  final Widget picker;

  /// Only for a period of more than one day.
  final Widget? chart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formats = context.formats;
    final tone = context.appColors.pump;
    final text = Theme.of(context).textTheme;

    final summary = PumpSummary.of(entries);
    String amount(int ml) => l10n.feedAmount(formats.number(ml));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Gap.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.sm,
          children: [
            Text(l10n.pumpSummaryTitle, style: text.titleMedium),
            picker,
            // Three side by side, like in the web app.
            StatRow([
              StatTile(
                value: formats.number(summary.count),
                label: countLabel,
                tone: tone,
              ),
              StatTile(
                value: amount(summary.totalMl),
                label: l10n.pumpSummaryTotal,
                tone: tone,
              ),
              StatTile(
                value: switch (summary.averageMl) {
                  final average? => amount(average),
                  null => '–',
                },
                label: l10n.pumpSummaryAverage,
                tone: tone,
              ),
            ]),
            ?IntervalBand.maybe(
              entries.map((entry) => entry.loggedAt),
              title: l10n.pumpIntervalTitle,
            ),
            if (chart case final chart?) ...[
              const SizedBox(height: Gap.xs),
              chart,
            ],
          ],
        ),
      ),
    );
  }
}
