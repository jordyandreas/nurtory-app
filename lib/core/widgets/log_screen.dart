import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/format/log_texts.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/logs/session_intervals.dart';
import 'package:nurtory/core/share/whatsapp.dart';
import 'package:nurtory/core/time/calendar.dart';
import 'package:nurtory/core/time/current_minute.dart';
import 'package:nurtory/core/time/summary_period.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/daily_chart.dart';
import 'package:nurtory/core/widgets/day_strip.dart';
import 'package:nurtory/core/widgets/empty_state.dart';
import 'package:nurtory/core/widgets/log_actions.dart';
import 'package:nurtory/core/widgets/log_cards.dart';
import 'package:nurtory/core/widgets/log_form.dart';
import 'package:nurtory/core/widgets/period_picker.dart';
import 'package:nurtory/core/widgets/stat_tile.dart';
import 'package:nurtory/l10n/l10n.dart';

/// The state of a screen with one kind of log [T]: the day that is shown, the
/// period of the summary, and what the + button and the ⋮ menu do.
mixin LogScreenState<W extends ConsumerStatefulWidget, T> on ConsumerState<W> {
  /// The day that is shown. Null means today, so a screen left open overnight
  /// moves on to the new day.
  DateTime? chosenDay;

  /// The days that the summary covers.
  SummaryPeriod period = const ChosenDay();

  LogTime loggedAtOf(T log);

  /// Opens the form. Returns the saved log, or null when it was closed.
  Future<T?> showForm({T? initial});

  String shareTextOf(T log);

  /// Throws when nothing was deleted.
  Future<void> deleteLog(T log);

  /// What the message says after [log] was deleted.
  String deletedMessageOf(T log);

  /// Like the web app, choosing a day also shows the summary of that day.
  void choose(DateTime day) {
    final today = dayOf(ref.read(currentMinuteProvider));
    setState(() {
      chosenDay = day == today ? null : day;
      period = const ChosenDay();
    });
  }

  void changePeriod(SummaryPeriod value) => setState(() => period = value);

  Future<void> open([T? initial]) async {
    final saved = await showForm(initial: initial);
    // Show the new log, also when it was logged for another day.
    if (saved != null && mounted) choose(dayOf(loggedAtOf(saved).toDateTime()));
  }

  Future<void> act(T log, LogAction action) async {
    final l10n = context.l10n;
    switch (action) {
      case LogAction.edit:
        await open(log);
      case LogAction.share:
        final opened = await ref.read(shareOnWhatsAppProvider)(
          shareTextOf(log),
        );
        if (!opened && mounted) showLogMessage(context, l10n.shareFailed);
      case LogAction.delete:
        if (!await confirmDelete(context)) return;
        try {
          await deleteLog(log);
          if (mounted) showLogMessage(context, deletedMessageOf(log));
        } on Exception {
          if (mounted) showLogMessage(context, l10n.logDeleteError);
        }
    }
  }
}

/// What the summary of a period gets: its logs, and the period picker and
/// chart to place.
typedef LogPeriodView<T> = ({
  List<T> logs,
  SummaryPeriod period,
  DateTime chosenDay,
  DateTime today,
  Widget picker,
  Widget? chart,
});

/// The last log, then the summary and history of one day.
class LogDayView<T> extends ConsumerWidget {
  const new(
    this.logs, {
    required this.loggedAt,
    required this.icon,
    required this.tone,
    required this.cardTitle,
    required this.cardDetails,
    required this.summary,
    required this.chartTitle,
    required this.chartHint,
    required this.chartPoint,
    required this.chosenDay,
    required this.onChosen,
    required this.period,
    required this.onPeriodChanged,
    required this.onEdit,
    required this.onAction,
    this.lastDetails,
    this.top,
    this.chartValue,
    this.chartValueLabel,
    super.key,
  }) : assert(
         (lastDetails == null) != (top == null),
         'Either the default last card or an own top',
       );

  /// By date, newest first, and never empty.
  final Map<String, List<T>> logs;
  final LogTime Function(T log) loggedAt;
  final AppIcons icon;
  final Tone tone;

  /// What the card of the last log says under the time.
  final String Function(T log)? lastDetails;

  /// Instead of the card of the last log, for a screen that needs more.
  final Widget? top;
  final String Function(T log) cardTitle;
  final String Function(T log) cardDetails;
  final Widget Function(LogPeriodView<T> view) summary;
  final String chartTitle;
  final String chartHint;
  final String Function(int count, String date) chartPoint;

  /// The value of a date in the chart. The number of logs that day when null.
  final int Function(String date)? chartValue;
  final String Function(int value)? chartValueLabel;

  final DateTime? chosenDay;
  final ValueChanged<DateTime> onChosen;
  final SummaryPeriod period;
  final ValueChanged<SummaryPeriod> onPeriodChanged;
  final ValueChanged<T> onEdit;
  final void Function(T log, LogAction action) onAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final formats = context.formats;
    final theme = Theme.of(context);

    final today = ref.watch(currentMinuteProvider.select(dayOf));
    final latest = latestLog(logs.values.first, loggedAt) as T;
    // A log from a phone in another time zone can be ahead of today.
    final latestDay = dayOf(loggedAt(latest).toDateTime());
    final newest = latestDay.isAfter(today) ? latestDay : today;
    final day = chosenDay ?? today;
    final entries = logs[LogTime.from(day).date] ?? const [];
    final periodDays = period.days(chosenDay: day, today: today);
    final inPeriod = [
      for (final periodDay in periodDays)
        ...?logs[LogTime.from(periodDay).date],
    ];

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: Gap.lg),
          sliver: SliverToBoxAdapter(
            child:
                top ??
                LastLogCard(
                  loggedAt: loggedAt(latest),
                  details: lastDetails!(latest),
                  tone: tone,
                ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.only(top: Gap.lg),
          sliver: SliverToBoxAdapter(
            child: DayStrip(
              newest: newest,
              selected: day,
              isMarked: (day) => logs.containsKey(LogTime.from(day).date),
              onSelected: onChosen,
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: Gap.lg),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        foregroundColor: theme.colorScheme.onSurface,
                      ),
                      onPressed: () => _pickDay(context, day, newest),
                      iconAlignment: IconAlignment.end,
                      icon: const Icon(Icons.expand_more, size: 20),
                      label: Text(formats.fullDate(day)),
                    ),
                  ),
                ),
                Text(
                  l10n.logCount(entries.length),
                  style: theme.textTheme.labelLarge!.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        // Shown on an empty day too, so another period can still be chosen.
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: Gap.lg),
          sliver: SliverToBoxAdapter(
            child: summary((
              logs: inPeriod,
              period: period,
              chosenDay: day,
              today: today,
              picker: PeriodPicker(
                period: period,
                chosenDay: day,
                today: today,
                onChanged: onPeriodChanged,
              ),
              chart: periodDays.length < 2
                  ? null
                  : DailyChart(
                      days: [
                        for (final periodDay in periodDays)
                          (
                            day: periodDay,
                            value: _chartValueOf(LogTime.from(periodDay).date),
                          ),
                      ],
                      today: today,
                      title: chartTitle,
                      hint: chartHint,
                      pointLabel: chartPoint,
                      valueLabel: chartValueLabel,
                    ),
            )),
          ),
        ),
        if (entries.isEmpty)
          SliverToBoxAdapter(
            child: EmptyState(
              icon: icon,
              tone: tone,
              message: l10n.logEmptyDay,
            ),
          )
        else
          SliverPadding(
            // Keeps the last log clear of the button.
            padding: const EdgeInsets.fromLTRB(Gap.lg, Gap.md, Gap.lg, 88),
            sliver: SliverList.separated(
              itemCount: entries.length,
              separatorBuilder: (_, _) => const SizedBox(height: Gap.sm),
              itemBuilder: (_, index) {
                final entry = entries[index];
                return LogCard(
                  loggedAt: loggedAt(entry),
                  icon: icon,
                  tone: tone,
                  title: cardTitle(entry),
                  details: cardDetails(entry),
                  onTap: () => onEdit(entry),
                  menu: LogMenu(
                    onSelected: (action) => onAction(entry, action),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  int _chartValueOf(String date) =>
      chartValue?.call(date) ?? logs[date]?.length ?? 0;

  Future<void> _pickDay(
    BuildContext context,
    DateTime day,
    DateTime newest,
  ) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: day,
      firstDate: DateTime(2000),
      lastDate: newest,
    );
    if (picked != null && context.mounted) onChosen(dayOf(picked));
  }
}

/// The time between the sessions of a period: average, shortest and longest.
class IntervalBand extends StatelessWidget {
  const new(this.intervals, {required this.title, super.key});

  /// Null until there are two sessions, so nothing takes room in the card.
  static IntervalBand? maybe(Iterable<LogTime> times, {required String title}) {
    final intervals = SessionIntervals.between(times);
    return intervals == null ? null : IntervalBand(intervals, title: title);
  }

  final SessionIntervals intervals;
  final String title;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.sm,
      children: [
        const SizedBox(height: Gap.xs),
        Text(title, style: Theme.of(context).textTheme.titleSmall),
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
    );
  }
}
