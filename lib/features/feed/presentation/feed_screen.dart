import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/logs/log_time.dart';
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
import 'package:nurtory/core/widgets/period_picker.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/feed/domain/feed_summary.dart';
import 'package:nurtory/features/feed/feed_providers.dart';
import 'package:nurtory/features/feed/presentation/feed_form.dart';
import 'package:nurtory/features/feed/presentation/feed_summary_card.dart';
import 'package:nurtory/features/feed/presentation/feed_texts.dart';
import 'package:nurtory/l10n/l10n.dart';

class FeedScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends ConsumerState<FeedScreen> {
  /// The day that is shown. Null means today, so a screen left open overnight
  /// moves on to the new day.
  DateTime? _chosenDay;

  /// The days that the summary covers.
  SummaryPeriod _period = const ChosenDay();

  /// Like the web app, choosing a day also shows the summary of that day.
  void _choose(DateTime day) {
    final today = dayOf(ref.read(currentMinuteProvider));
    setState(() {
      _chosenDay = day == today ? null : day;
      _period = const ChosenDay();
    });
  }

  Future<void> _open([FeedEntry? initial]) async {
    final saved = await showFeedForm(context, initial: initial);
    // Show the new feed, also when it was logged for another day.
    if (saved != null && mounted) _choose(dayOf(saved.loggedAt.toDateTime()));
  }

  Future<void> _act(FeedEntry entry, LogAction action) async {
    final l10n = context.l10n;
    switch (action) {
      case LogAction.edit:
        await _open(entry);
      case LogAction.share:
        final opened = await ref.read(shareOnWhatsAppProvider)(
          l10n.feedShareText(entry, context.formats),
        );
        if (!opened && mounted) showFeedMessage(context, l10n.shareFailed);
      case LogAction.delete:
        if (!await confirmDelete(context)) return;
        final repository = ref.read(feedRepositoryProvider);
        if (repository == null) return;
        try {
          await repository.delete(entry.id);
          if (mounted) showFeedMessage(context, l10n.feedDeleted);
        } on Exception {
          if (mounted) showFeedMessage(context, l10n.logDeleteError);
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Widget message(String text) => EmptyState(
      icon: AppIcons.feed,
      tone: context.appColors.feed,
      message: text,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navFeed)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.feedAdd,
        onPressed: _open,
        child: const Icon(Icons.add),
      ),
      body: switch (ref.watch(feedsByDateProvider)) {
        AsyncValue(value: final feeds?) when feeds.isEmpty => message(
          l10n.feedEmpty,
        ),
        AsyncValue(value: final feeds?) => _FeedDay(
          feeds,
          chosenDay: _chosenDay,
          onChosen: _choose,
          period: _period,
          onPeriodChanged: (period) => setState(() => _period = period),
          onEdit: _open,
          onAction: _act,
        ),
        AsyncError() => message(l10n.feedLoadError),
        // Reading from the phone takes a moment, too short for a spinner.
        _ => const SizedBox.shrink(),
      },
    );
  }
}

/// The last feed, then the summary and history of one day.
class _FeedDay extends ConsumerWidget {
  const new(
    this.feeds, {
    required this.chosenDay,
    required this.onChosen,
    required this.period,
    required this.onPeriodChanged,
    required this.onEdit,
    required this.onAction,
  });

  /// By date, newest first, and never empty.
  final Map<String, List<FeedEntry>> feeds;
  final DateTime? chosenDay;
  final ValueChanged<DateTime> onChosen;
  final SummaryPeriod period;
  final ValueChanged<SummaryPeriod> onPeriodChanged;
  final ValueChanged<FeedEntry> onEdit;
  final void Function(FeedEntry entry, LogAction action) onAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final formats = context.formats;
    final theme = Theme.of(context);
    final tone = context.appColors.feed;

    final today = ref.watch(currentMinuteProvider.select(dayOf));
    final latest = latestFeed(feeds.values.first)!;
    // A feed from a phone in another time zone can be ahead of today.
    final latestDay = dayOf(latest.loggedAt.toDateTime());
    final newest = latestDay.isAfter(today) ? latestDay : today;
    final day = chosenDay ?? today;
    final entries = feeds[LogTime.from(day).date] ?? const [];
    final periodDays = period.days(chosenDay: day, today: today);
    final inPeriod = [
      for (final periodDay in periodDays)
        ...?feeds[LogTime.from(periodDay).date],
    ];

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: Gap.lg),
          sliver: SliverToBoxAdapter(
            child: LastLogCard(
              loggedAt: latest.loggedAt,
              details: [
                l10n.feedKind(latest),
                l10n.feedDetails(latest, formats),
              ].where((text) => text.isNotEmpty).join(' · '),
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
              isMarked: (day) => feeds.containsKey(LogTime.from(day).date),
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
            child: FeedSummaryCard(
              inPeriod,
              countLabel: l10n.feedCount(
                period,
                chosenDay: day,
                today: today,
                formats: formats,
              ),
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
                            value:
                                feeds[LogTime.from(periodDay).date]?.length ??
                                0,
                          ),
                      ],
                      today: today,
                      title: l10n.feedChartTitle,
                      hint: l10n.feedChartHint,
                      pointLabel: l10n.feedChartPoint,
                    ),
            ),
          ),
        ),
        if (entries.isEmpty)
          SliverToBoxAdapter(
            child: EmptyState(
              icon: AppIcons.feed,
              tone: tone,
              message: l10n.logEmptyDay,
            ),
          )
        else
          SliverPadding(
            // Keeps the last feed clear of the button.
            padding: const EdgeInsets.fromLTRB(Gap.lg, Gap.md, Gap.lg, 88),
            sliver: SliverList.separated(
              itemCount: entries.length,
              separatorBuilder: (_, _) => const SizedBox(height: Gap.sm),
              itemBuilder: (_, index) {
                final entry = entries[index];
                return LogCard(
                  loggedAt: entry.loggedAt,
                  icon: AppIcons.feed,
                  tone: tone,
                  title: l10n.feedKind(entry),
                  details: l10n.feedDetails(entry, formats),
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
