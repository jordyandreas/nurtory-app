import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/format/log_texts.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/time/current_minute.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/empty_state.dart';
import 'package:nurtory/core/widgets/large_text.dart';
import 'package:nurtory/core/widgets/log_cards.dart';
import 'package:nurtory/core/widgets/log_screen.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_timeline.dart';
import 'package:nurtory/features/sleep/presentation/sleep_form.dart';
import 'package:nurtory/features/sleep/presentation/sleep_summary_card.dart';
import 'package:nurtory/features/sleep/presentation/sleep_texts.dart';
import 'package:nurtory/features/sleep/sleep_providers.dart';
import 'package:nurtory/l10n/l10n.dart';

class SleepScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<SleepScreen> createState() => _SleepScreenState();
}

class _SleepScreenState extends ConsumerState<SleepScreen>
    with LogScreenState<SleepScreen, SleepEntry> {
  @override
  LogTime loggedAtOf(SleepEntry log) => log.loggedAt;

  @override
  Future<SleepEntry?> showForm({SleepEntry? initial}) =>
      showSleepForm(context, initial: initial);

  @override
  String shareTextOf(SleepEntry log) => context.l10n.sleepShareText(
    log,
    ref.read(sleepEntriesProvider).value ?? const [],
  );

  @override
  Future<void> deleteLog(SleepEntry log) async {
    await ref.read(sleepRepositoryProvider)?.delete(log.id);
  }

  @override
  String deletedMessageOf(SleepEntry log) => context.l10n.sleepDeleted;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formats = context.formats;
    final tone = context.appColors.sleep;
    final now = ref.watch(currentMinuteProvider);
    Widget message(String text) =>
        EmptyState(icon: AppIcons.sleep, tone: tone, message: text);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navSleep)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.sleepAdd,
        onPressed: open,
        child: const Icon(Icons.add),
      ),
      body: switch (ref.watch(sleepsByDateProvider)) {
        AsyncValue(value: final sleeps?) when sleeps.isEmpty => message(
          l10n.sleepEmpty,
        ),
        AsyncValue(value: final sleeps?) => () {
          // Durations pair moments across days, so they come from all of them.
          final timeline = SleepTimeline(sleeps.values.expand((day) => day));
          final rows = timeline.rowMinutes;
          return LogDayView<SleepEntry>(
            sleeps,
            loggedAt: loggedAtOf,
            icon: AppIcons.sleep,
            tone: tone,
            top: _LastMoments(
              sleeps.values.expand((day) => day),
              timeline: timeline,
              now: now,
            ),
            cardTitle: (entry) => l10n.sleepMoment(entry.kind),
            cardDetails: (entry) => l10n.sleepRowDetails(entry, rows),
            summary: (view) => SleepSummaryCard(
              timeline,
              days: view.period.days(
                chosenDay: view.chosenDay,
                today: view.today,
              ),
              today: view.today,
              now: now,
              countLabel: l10n.sleepCount(
                view.period,
                chosenDay: view.chosenDay,
                today: view.today,
                formats: formats,
              ),
              picker: view.picker,
              chart: view.chart,
            ),
            chartTitle: l10n.sleepChartTitle,
            chartHint: l10n.sleepChartHint,
            chartPoint: (minutes, date) => l10n.sleepChartPoint(
              l10n.duration(Duration(minutes: minutes)),
              date,
            ),
            chartValue: (date) => timeline.minutesByDay[date] ?? 0,
            chartValueLabel: (minutes) =>
                l10n.duration(Duration(minutes: minutes)),
            chosenDay: chosenDay,
            onChosen: choose,
            period: period,
            onPeriodChanged: changePeriod,
            onEdit: open,
            onAction: act,
          );
        }(),
        AsyncError() => message(l10n.sleepLoadError),
        // Reading from the phone takes a moment, too short for a spinner.
        _ => const SizedBox.shrink(),
      },
    );
  }
}

/// When the baby last fell asleep and last woke up, like the web app.
class _LastMoments extends StatelessWidget {
  const new(this.entries, {required this.timeline, required this.now});

  final Iterable<SleepEntry> entries;
  final SleepTimeline timeline;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tone = context.appColors.sleep;
    String duration(int minutes) => l10n.duration(Duration(minutes: minutes));
    SleepEntry? latest(SleepKind kind) => latestLog(
      entries.where((entry) => entry.kind == kind),
      (entry) => entry.loggedAt,
    );

    final lastSleep = latest(SleepKind.sleep);
    final lastWake = latest(SleepKind.wake);
    final active = timeline.activeSleep;
    final cards = [
      if (lastSleep != null)
        LastLogCard(
          label: l10n.sleepLastSleep,
          loggedAt: lastSleep.loggedAt,
          details: active == null
              ? ''
              : l10n.sleepOngoingFor(
                  duration(SleepTimeline.elapsedSince(active, now)),
                ),
          tone: tone,
        ),
      if (lastWake != null)
        LastLogCard(
          label: l10n.sleepLastWake,
          loggedAt: lastWake.loggedAt,
          details: switch (timeline.durations[lastWake.id]) {
            final minutes? when minutes > 0 => l10n.sleepDurationPreview(
              duration(minutes),
            ),
            _ => '',
          },
          tone: tone,
        ),
    ];

    if (cards.length == 1 || context.isLargeText) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.sm,
        children: cards,
      );
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.sm,
        children: [for (final card in cards) Expanded(child: card)],
      ),
    );
  }
}
