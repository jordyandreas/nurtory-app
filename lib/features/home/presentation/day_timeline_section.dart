import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/format/log_texts.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/time/calendar.dart';
import 'package:nurtory/core/time/current_minute.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/day_strip.dart';
import 'package:nurtory/core/widgets/empty_state.dart';
import 'package:nurtory/core/widgets/log_actions.dart';
import 'package:nurtory/core/widgets/log_cards.dart';
import 'package:nurtory/core/widgets/log_screen.dart';
import 'package:nurtory/features/feed/feed_providers.dart';
import 'package:nurtory/features/feed/presentation/feed_form.dart';
import 'package:nurtory/features/feed/presentation/feed_texts.dart';
import 'package:nurtory/features/home/domain/day_timeline.dart';
import 'package:nurtory/features/pump/presentation/pump_form.dart';
import 'package:nurtory/features/pump/presentation/pump_texts.dart';
import 'package:nurtory/features/pump/pump_providers.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_timeline.dart';
import 'package:nurtory/features/sleep/presentation/sleep_form.dart';
import 'package:nurtory/features/sleep/presentation/sleep_texts.dart';
import 'package:nurtory/features/sleep/sleep_providers.dart';
import 'package:nurtory/l10n/l10n.dart';

/// Every log of one day on Home, with a filter by kind, like the web app.
/// A log is edited, shared and deleted the same way as in its own tab.
class DayTimelineSection extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<DayTimelineSection> createState() => _DayTimelineState();
}

class _DayTimelineState extends ConsumerState<DayTimelineSection>
    with LogScreenState<DayTimelineSection, TimelineItem> {
  /// Null shows every kind.
  TimelineKind? filter;

  List<SleepEntry> get _sleeps => ref.read(sleepEntriesProvider).value ?? [];

  @override
  LogTime loggedAtOf(TimelineItem log) => log.loggedAt;

  @override
  Future<TimelineItem?> showForm({TimelineItem? initial}) => switch (initial) {
    FeedItem(:final entry) => _wrap(
      showFeedForm(context, initial: entry),
      FeedItem.new,
    ),
    PumpItem(:final entry) => _wrap(
      showPumpForm(context, initial: entry),
      PumpItem.new,
    ),
    SleepItem(:final entry) => _wrap(
      showSleepForm(context, initial: entry),
      SleepItem.new,
    ),
    // Home logs new entries with its own buttons.
    null => Future.value(),
  };

  static Future<TimelineItem?> _wrap<T>(
    Future<T?> saving,
    TimelineItem Function(T saved) item,
  ) async => switch (await saving) {
    final saved? => item(saved),
    null => null,
  };

  @override
  String shareTextOf(TimelineItem log) {
    final l10n = context.l10n;
    final formats = context.formats;
    return switch (log) {
      FeedItem(:final entry) => l10n.feedShareText(entry, formats),
      PumpItem(:final entry) => l10n.pumpShareText(entry, formats),
      SleepItem(:final entry) => l10n.sleepShareText(entry, _sleeps),
    };
  }

  @override
  Future<void> deleteLog(TimelineItem log) async {
    await switch (log) {
      FeedItem(:final id) => ref.read(feedRepositoryProvider)?.delete(id),
      PumpItem(:final id) => ref.read(pumpRepositoryProvider)?.delete(id),
      SleepItem(:final id) => ref.read(sleepRepositoryProvider)?.delete(id),
    };
  }

  @override
  String deletedMessageOf(TimelineItem log) => switch (log.kind) {
    TimelineKind.feed => context.l10n.feedDeleted,
    TimelineKind.pump => context.l10n.pumpDeleted,
    TimelineKind.sleep => context.l10n.sleepDeleted,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formats = context.formats;
    final theme = Theme.of(context);
    final feeds = ref.watch(feedEntriesProvider).value ?? const [];
    final pumps = ref.watch(pumpEntriesProvider).value ?? const [];
    final sleeps = ref.watch(sleepEntriesProvider).value ?? const [];
    final today = ref.watch(currentMinuteProvider.select(dayOf));

    final day = chosenDay ?? today;
    final date = LogTime.from(day).date;
    final dates = loggedDates(feeds: feeds, pumps: pumps, sleeps: sleeps);
    // A log from a phone in another time zone can be ahead of today.
    final latest = dates.isEmpty ? null : (dates.toList()..sort()).last;
    final latestDay = latest == null ? today : DateTime.parse(latest);
    final newest = latestDay.isAfter(today) ? latestDay : today;

    final timeline = dayTimeline(
      date: date,
      feeds: feeds,
      pumps: pumps,
      sleeps: sleeps,
    );
    final shown = [
      for (final item in timeline)
        if (filter == null || item.kind == filter) item,
    ];
    final sleepDurations = SleepTimeline(sleeps).durations;
    final isToday = day == today;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.md,
      children: [
        Semantics(
          header: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isToday ? l10n.homeTimelineTitle : formats.fullDate(day),
                style: theme.textTheme.titleMedium,
              ),
              if (isToday)
                Text(
                  formats.fullDate(day),
                  style: theme.textTheme.bodySmall!.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
        DayStrip(
          newest: newest,
          selected: day,
          isMarked: (day) => dates.contains(LogTime.from(day).date),
          onSelected: choose,
        ),
        _Filters(
          value: filter,
          timeline: timeline,
          onChanged: (value) => setState(() => filter = value),
        ),
        if (shown.isEmpty)
          EmptyState(
            icon: _iconOf(filter),
            tone: _toneOf(context, filter),
            message: switch (filter) {
              null when isToday => l10n.homeTimelineEmpty,
              null => l10n.logEmptyDay,
              TimelineKind.feed => l10n.homeFilterEmptyFeed,
              TimelineKind.pump => l10n.homeFilterEmptyPump,
              TimelineKind.sleep => l10n.homeFilterEmptySleep,
            },
          )
        else
          for (final item in shown)
            LogCard(
              key: ValueKey('${item.kind.name}-${item.id}'),
              loggedAt: item.loggedAt,
              icon: _iconOf(item.kind),
              tone: _toneOf(context, item.kind),
              title: _titleOf(l10n, item.kind),
              details: switch (item) {
                FeedItem(:final entry) => [
                  l10n.feedKind(entry),
                  l10n.feedDetails(entry, formats),
                ].where((part) => part.isNotEmpty).join(' · '),
                PumpItem(:final entry) => l10n.pumpAmount(entry, formats),
                SleepItem(:final entry) => _sleepDetails(
                  l10n,
                  entry,
                  sleepDurations[entry.id],
                ),
              },
              onTap: () => open(item),
              menu: LogMenu(onSelected: (action) => act(item, action)),
            ),
      ],
    );
  }

  /// Like the web timeline: the moment, and for a wake the whole sleep
  /// before it, not only its part on this day.
  String _sleepDetails(AppLocalizations l10n, SleepEntry entry, int? minutes) =>
      [
        l10n.sleepMoment(entry.kind),
        if (minutes != null && minutes > 0)
          l10n.sleepDurationPreview(l10n.duration(Duration(minutes: minutes))),
      ].join(' · ');
}

/// "Semua 4", "Susu 2" and so on. The counts are of the chosen day.
class _Filters extends StatelessWidget {
  const new({
    required this.value,
    required this.timeline,
    required this.onChanged,
  });

  final TimelineKind? value;
  final List<TimelineItem> timeline;
  final ValueChanged<TimelineKind?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Widget chip(TimelineKind? kind, String label) {
      final count = kind == null
          ? timeline.length
          : timeline.where((item) => item.kind == kind).length;
      return ChoiceChip(
        showCheckmark: false,
        avatar: kind == null
            ? null
            : IconTheme.merge(
                data: const IconThemeData(size: 18),
                child: AppIcon(_iconOf(kind)),
              ),
        label: Text('$label $count'),
        selected: value == kind,
        onSelected: (_) => onChanged(kind),
      );
    }

    return Semantics(
      container: true,
      label: l10n.homeFilterLabel,
      child: Wrap(
        spacing: Gap.sm,
        runSpacing: Gap.sm,
        children: [
          chip(null, l10n.homeFilterAll),
          for (final kind in TimelineKind.values)
            chip(kind, _titleOf(l10n, kind)),
        ],
      ),
    );
  }
}

AppIcons _iconOf(TimelineKind? kind) => switch (kind) {
  null => AppIcons.home,
  TimelineKind.feed => AppIcons.feed,
  TimelineKind.pump => AppIcons.pump,
  TimelineKind.sleep => AppIcons.sleep,
};

Tone _toneOf(BuildContext context, TimelineKind? kind) {
  final colors = context.appColors;
  return switch (kind) {
    null => colors.lilac,
    TimelineKind.feed => colors.feed,
    TimelineKind.pump => colors.pump,
    TimelineKind.sleep => colors.sleep,
  };
}

String _titleOf(AppLocalizations l10n, TimelineKind kind) => switch (kind) {
  TimelineKind.feed => l10n.navFeed,
  TimelineKind.pump => l10n.navPump,
  TimelineKind.sleep => l10n.navSleep,
};
