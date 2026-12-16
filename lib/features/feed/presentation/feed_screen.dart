import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/empty_state.dart';
import 'package:nurtory/core/widgets/log_screen.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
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

class _FeedScreenState extends ConsumerState<FeedScreen>
    with LogScreenState<FeedScreen, FeedEntry> {
  @override
  LogTime loggedAtOf(FeedEntry log) => log.loggedAt;

  @override
  Future<FeedEntry?> showForm({FeedEntry? initial}) =>
      showFeedForm(context, initial: initial);

  @override
  String shareTextOf(FeedEntry log) =>
      context.l10n.feedShareText(log, context.formats);

  @override
  Future<void> deleteLog(FeedEntry log) async {
    await ref.read(feedRepositoryProvider)?.delete(log.id);
  }

  @override
  String deletedMessageOf(FeedEntry log) => context.l10n.feedDeleted;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formats = context.formats;
    final tone = context.appColors.feed;
    Widget message(String text) =>
        EmptyState(icon: AppIcons.feed, tone: tone, message: text);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navFeed)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.feedAdd,
        onPressed: open,
        child: const Icon(Icons.add),
      ),
      body: switch (ref.watch(feedsByDateProvider)) {
        AsyncValue(value: final feeds?) when feeds.isEmpty => message(
          l10n.feedEmpty,
        ),
        AsyncValue(value: final feeds?) => LogDayView<FeedEntry>(
          feeds,
          loggedAt: loggedAtOf,
          icon: AppIcons.feed,
          tone: tone,
          lastDetails: (feed) => [
            l10n.feedKind(feed),
            l10n.feedDetails(feed, formats),
          ].where((text) => text.isNotEmpty).join(' · '),
          cardTitle: l10n.feedKind,
          cardDetails: (feed) => l10n.feedDetails(feed, formats),
          summary: (view) => FeedSummaryCard(
            view.logs,
            countLabel: l10n.feedCount(
              view.period,
              chosenDay: view.chosenDay,
              today: view.today,
              formats: formats,
            ),
            picker: view.picker,
            chart: view.chart,
          ),
          chartTitle: l10n.feedChartTitle,
          chartHint: l10n.feedChartHint,
          chartPoint: l10n.feedChartPoint,
          chosenDay: chosenDay,
          onChosen: choose,
          period: period,
          onPeriodChanged: changePeriod,
          onEdit: open,
          onAction: act,
        ),
        AsyncError() => message(l10n.feedLoadError),
        // Reading from the phone takes a moment, too short for a spinner.
        _ => const SizedBox.shrink(),
      },
    );
  }
}
