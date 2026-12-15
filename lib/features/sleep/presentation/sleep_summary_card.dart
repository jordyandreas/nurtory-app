import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/app/theme/app_theme.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/format/log_texts.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/widgets/stat_tile.dart';
import 'package:nurtory/features/sleep/domain/sleep_timeline.dart';
import 'package:nurtory/l10n/l10n.dart';

/// Sleep and awake time in a period, with [picker] to choose the period.
///
/// Unlike other summaries this works from all moments, not only those in the
/// period: a night that began the day before still counts for its last part.
class SleepSummaryCard extends StatelessWidget {
  const new(
    this.timeline, {
    required this.days,
    required this.today,
    required this.now,
    required this.countLabel,
    required this.picker,
    this.chart,
    super.key,
  });

  final SleepTimeline timeline;

  /// The days of the period, oldest first.
  final List<DateTime> days;
  final DateTime today;
  final DateTime now;

  /// Says what was counted, for example "sesi hari ini".
  final String countLabel;
  final Widget picker;

  /// Only for a period of more than one day.
  final Widget? chart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formats = context.formats;
    final colors = context.appColors;
    final tone = colors.sleep;
    final text = Theme.of(context).textTheme;
    String duration(int minutes) => l10n.duration(Duration(minutes: minutes));
    String? running(int minutes) =>
        minutes > 0 ? l10n.sleepOngoingExtra(duration(minutes)) : null;

    final dates = [for (final day in days) LogTime.from(day).date];
    final from = dates.first;
    final to = dates.last;
    final summary = SleepSummary.of(timeline.sleepsBetween(from, to));
    final total = dates.map((date) => timeline.minutesByDay[date] ?? 0).sum;
    final todayDate = LogTime.from(today).date;
    final hasToday = dates.contains(todayDate);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Gap.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.sm,
          children: [
            Text(l10n.sleepSummaryTitle, style: text.titleMedium),
            picker,
            // Like the web: "3 sesi hari ini" above four tiles.
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: formats.number(summary.count),
                    style: text.bodyMedium!.tabular.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(text: ' $countLabel'),
                ],
              ),
            ),
            StatRow([
              StatTile(
                value: duration(total),
                label: l10n.sleepSummaryTotal,
                tone: tone,
                note: running(
                  hasToday ? timeline.ongoingSleepOn(todayDate, now) : 0,
                ),
              ),
              StatTile(
                value: duration(timeline.awakeBetween(from, to)),
                label: l10n.sleepSummaryAwake,
                tone: colors.sky,
                note: running(
                  hasToday ? timeline.ongoingAwakeOn(todayDate, now) : 0,
                ),
              ),
            ]),
            StatRow([
              StatTile(
                value: duration(summary.longestMinutes),
                label: l10n.sleepSummaryLongest,
                tone: colors.lilac,
              ),
              StatTile(
                value: duration(summary.averageMinutes),
                label: l10n.sleepSummaryAverage,
                tone: colors.mint,
              ),
            ]),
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
