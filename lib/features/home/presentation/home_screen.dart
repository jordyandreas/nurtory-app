import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/language/language_button.dart';
import 'package:nurtory/app/router/app_router.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/format/log_texts.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/time/current_minute.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/large_text.dart';
import 'package:nurtory/features/auth/presentation/account_button.dart';
import 'package:nurtory/features/feed/feed_providers.dart';
import 'package:nurtory/features/feed/presentation/feed_form.dart';
import 'package:nurtory/features/feed/presentation/feed_texts.dart';
import 'package:nurtory/features/home/domain/today_activity.dart';
import 'package:nurtory/features/home/presentation/day_timeline_section.dart';
import 'package:nurtory/features/pump/presentation/pump_form.dart';
import 'package:nurtory/features/pump/presentation/pump_texts.dart';
import 'package:nurtory/features/pump/pump_providers.dart';
import 'package:nurtory/features/sleep/domain/sleep_timeline.dart';
import 'package:nurtory/features/sleep/presentation/sleep_form.dart';
import 'package:nurtory/features/sleep/sleep_providers.dart';
import 'package:nurtory/l10n/l10n.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Nurtory'),
      actions: const [LanguageButton(), AccountButton()],
    ),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(Gap.lg, 0, Gap.lg, Gap.xl),
      children: const [
        _Greeting(),
        SizedBox(height: Gap.lg),
        _TodayCard(),
        SizedBox(height: Gap.lg),
        _QuickLog(),
        SizedBox(height: Gap.xl),
        DayTimelineSection(),
      ],
    ),
  );
}

/// "Selamat pagi", then the time and the date, like the web app.
class _Greeting extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final formats = context.formats;
    final theme = Theme.of(context);
    final now = ref.watch(currentMinuteProvider);
    final (text, emoji) = switch (Greeting.at(now)) {
      Greeting.morning => (l10n.homeGreetingMorning, '☀️'),
      Greeting.afternoon => (l10n.homeGreetingAfternoon, '🌤️'),
      Greeting.evening => (l10n.homeGreetingEvening, '🌙'),
      Greeting.night => (l10n.homeGreetingNight, '✨'),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // The emoji is only decoration, so the screen reader skips it.
        Semantics(
          header: true,
          label: text,
          child: ExcludeSemantics(
            child: Text('$text $emoji', style: theme.textTheme.headlineSmall),
          ),
        ),
        Text(
          [
            '${formats.time(now)} ${now.timeZoneName}',
            formats.fullDate(now),
          ].join(' · '),
          style: theme.textTheme.bodyMedium!.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// Today's totals for each kind, with its last log. A tap opens its tab.
class _TodayCard extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final formats = context.formats;
    final theme = Theme.of(context);
    final colors = context.appColors;
    final now = ref.watch(currentMinuteProvider);
    final today = LogTime.from(now).date;

    final feeds = ref.watch(feedEntriesProvider).value ?? const [];
    final pumps = ref.watch(pumpEntriesProvider).value ?? const [];
    final sleeps = ref.watch(sleepEntriesProvider).value ?? const [];
    final activity = TodayActivity.of(
      date: today,
      feeds: feeds,
      pumps: pumps,
      sleeps: sleeps,
    );
    final sleep = SleepTimeline(sleeps);
    String duration(int minutes) => l10n.duration(Duration(minutes: minutes));

    /// When something was last logged, with [details] below it.
    _Note? lastNote(LogTime? loggedAt, String details) {
      if (loggedAt == null) return null;
      final (:time, :ago) = l10n.lastLogged(
        loggedAt,
        now: now,
        formats: formats,
      );
      return _Note(time: time, ago: ago, details: details);
    }

    final lastFeed = latestLog(feeds, (entry) => entry.loggedAt);
    final lastPump = latestLog(pumps, (entry) => entry.loggedAt);
    final active = sleep.activeSleep;
    final ongoing = sleep.ongoingSleepOn(today, now);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Gap.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.md,
          children: [
            // Large text has no room for the count beside the title.
            Flex(
              direction: context.isLargeText ? Axis.vertical : Axis.horizontal,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Gap.sm,
              children: [
                Flexible(
                  fit: FlexFit.tight,
                  flex: context.isLargeText ? 0 : 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.homeActivityTitle,
                        style: theme.textTheme.titleMedium,
                      ),
                      Text(
                        l10n.homeActivityHint,
                        style: theme.textTheme.bodySmall!.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Chip(label: Text(l10n.homeActivityCount(activity.logCount))),
              ],
            ),
            _KindRow(
              icon: AppIcons.feed,
              tone: colors.feed,
              label: l10n.navFeed,
              value: l10n.homeFeedCount(activity.feedCount),
              detail: l10n.homeMlTotal(formats.number(activity.feedMl)),
              note: lastNote(lastFeed?.loggedAt, switch (lastFeed) {
                final feed? => [
                  l10n.feedKind(feed),
                  l10n.feedDetails(feed, formats),
                ].where((text) => text.isNotEmpty).join(' · '),
                null => '',
              }),
              route: AppRoutes.feed,
            ),
            _KindRow(
              icon: AppIcons.pump,
              tone: colors.pump,
              label: l10n.navPump,
              value: l10n.homePumpCount(activity.pumpCount),
              detail: l10n.homeMlTotal(formats.number(activity.pumpMl)),
              note: lastNote(lastPump?.loggedAt, switch (lastPump) {
                final pump? => l10n.pumpAmount(pump, formats),
                null => '',
              }),
              route: AppRoutes.pump,
            ),
            _KindRow(
              icon: AppIcons.sleep,
              tone: colors.sleep,
              label: l10n.navSleep,
              value: duration(activity.sleepMinutes),
              detail: ongoing > 0
                  ? l10n.sleepOngoingExtra(duration(ongoing))
                  : null,
              // Only while the baby sleeps, like the web.
              note: switch (active) {
                final active? => _Note(
                  label: l10n.sleepAsleepNow,
                  time: formats.time(active.loggedAt.toDateTime()),
                  ago: l10n.sleepForDuration(
                    duration(SleepTimeline.elapsedSince(active, now)),
                  ),
                ),
                null => null,
              },
              route: AppRoutes.sleep,
            ),
          ],
        ),
      ),
    );
  }
}

/// The last log under a kind's totals.
class _Note {
  const new({required this.time, this.label, this.ago, this.details = ''});

  final String? label;
  final String time;
  final String? ago;
  final String details;
}

class _KindRow extends StatelessWidget {
  const new({
    required this.icon,
    required this.tone,
    required this.label,
    required this.value,
    required this.route,
    this.detail,
    this.note,
  });

  final AppIcons icon;
  final Tone tone;
  final String label;
  final String value;
  final String? detail;
  final _Note? note;
  final String route;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final muted = text.bodySmall!.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final note = this.note;

    // One button for the screen reader, read as all its lines.
    return MergeSemantics(
      child: Semantics(
        button: true,
        child: Material(
          color: tone.background.withValues(alpha: 0.4),
          borderRadius: const BorderRadius.all(Radius.circular(Corner.message)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => context.go(route),
            child: Padding(
              padding: const EdgeInsets.all(Gap.md),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Gap.md,
                children: [
                  CircleAvatar(
                    backgroundColor: tone.background,
                    child: IconTheme.merge(
                      data: IconThemeData(color: tone.foreground),
                      child: AppIcon(icon),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(label, style: muted),
                        Text(value, style: text.titleMedium),
                        if (detail case final detail?)
                          Text(detail, style: muted),
                        if (note != null) ...[
                          const SizedBox(height: Gap.xs),
                          if (note.label case final label?)
                            Text(label, style: muted),
                          Text(
                            note.time,
                            style: text.bodySmall!.copyWith(
                              color: tone.foreground,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (note.ago case final ago?)
                            Text(
                              ago,
                              style: text.bodySmall!.copyWith(
                                color: tone.foreground,
                              ),
                            ),
                          if (note.details.isNotEmpty)
                            Text(note.details, style: muted),
                        ],
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Opens the form of a kind right from Home, like the web app's shortcuts.
/// The sleep form already suggests a wake while the baby sleeps.
class _QuickLog extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.appColors;
    final buttons = [
      _QuickButton(
        icon: AppIcons.feed,
        tone: colors.feed,
        label: l10n.feedAdd,
        onPressed: () => showFeedForm(context),
      ),
      _QuickButton(
        icon: AppIcons.pump,
        tone: colors.pump,
        label: l10n.pumpAdd,
        onPressed: () => showPumpForm(context),
      ),
      _QuickButton(
        icon: AppIcons.sleep,
        tone: colors.sleep,
        label: l10n.sleepAdd,
        onPressed: () => showSleepForm(context),
      ),
    ];

    // Two per row like the web, or one per row when the text is large.
    return LayoutBuilder(
      builder: (context, constraints) {
        final perRow = context.isLargeText ? 1 : 2;
        final width = (constraints.maxWidth - Gap.sm * (perRow - 1)) / perRow;
        return Wrap(
          spacing: Gap.sm,
          runSpacing: Gap.sm,
          children: [
            for (final button in buttons) SizedBox(width: width, child: button),
          ],
        );
      },
    );
  }
}

class _QuickButton extends StatelessWidget {
  const new({
    required this.icon,
    required this.tone,
    required this.label,
    required this.onPressed,
  });

  final AppIcons icon;
  final Tone tone;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => FilledButton.icon(
    style: FilledButton.styleFrom(
      backgroundColor: tone.background,
      foregroundColor: tone.foreground,
      minimumSize: const Size.fromHeight(52),
      padding: const EdgeInsets.symmetric(horizontal: Gap.md),
    ),
    onPressed: onPressed,
    icon: IconTheme.merge(
      data: IconThemeData(color: tone.foreground, size: 20),
      child: AppIcon(icon),
    ),
    label: Text(label, textAlign: TextAlign.center),
  );
}
