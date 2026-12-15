import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/format/log_texts.dart';
import 'package:nurtory/core/logs/session_intervals.dart';
import 'package:nurtory/core/widgets/stat_tile.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/feed/domain/feed_summary.dart';
import 'package:nurtory/l10n/l10n.dart';

/// Totals for the feeds of a period, with [picker] to choose the period.
class FeedSummaryCard extends StatelessWidget {
  const new(
    this.entries, {
    required this.countLabel,
    required this.picker,
    this.chart,
    super.key,
  });

  /// The feeds in the period.
  final List<FeedEntry> entries;

  /// Says what was counted, for example "minum hari ini".
  final String countLabel;
  final Widget picker;

  /// Only for a period of more than one day.
  final Widget? chart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formats = context.formats;
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;

    final summary = FeedSummary.of(entries);
    final intervals = SessionIntervals.between(
      entries.map((entry) => entry.loggedAt),
    );
    String amount(int ml) => l10n.feedAmount(formats.number(ml));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Gap.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.sm,
          children: [
            Text(l10n.feedSummaryTitle, style: text.titleMedium),
            picker,
            StatRow([
              StatTile(
                value: formats.number(summary.count),
                label: countLabel,
                tone: colors.feed,
              ),
              StatTile(
                value: amount(summary.totalMl),
                label: l10n.feedSummaryTotal,
                tone: colors.feed,
              ),
            ]),
            StatRow([
              StatTile(
                value: switch (summary.averageMl) {
                  final average? => amount(average),
                  null => '–',
                },
                label: l10n.feedSummaryAverage,
                tone: colors.feed,
              ),
              StatTile(
                value: l10n.duration(Duration(minutes: summary.nursingMinutes)),
                label: l10n.feedNursing,
                tone: colors.feed,
              ),
            ]),
            // Nothing to show until there are two feeds.
            if (intervals != null) ...[
              const SizedBox(height: Gap.xs),
              Text(l10n.feedIntervalTitle, style: text.titleSmall),
              StatRow([
                StatTile(
                  value: l10n.duration(intervals.average),
                  label: l10n.intervalAverage,
                  tone: colors.lilac,
                ),
                StatTile(
                  value: l10n.duration(intervals.shortest),
                  label: l10n.intervalShortest,
                  tone: colors.sky,
                ),
                StatTile(
                  value: l10n.duration(intervals.longest),
                  label: l10n.intervalLongest,
                  tone: colors.mint,
                ),
              ]),
            ],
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
