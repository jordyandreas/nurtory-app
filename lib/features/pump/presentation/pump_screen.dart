import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/empty_state.dart';
import 'package:nurtory/core/widgets/log_screen.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/pump/presentation/pump_form.dart';
import 'package:nurtory/features/pump/presentation/pump_summary_card.dart';
import 'package:nurtory/features/pump/presentation/pump_texts.dart';
import 'package:nurtory/features/pump/pump_providers.dart';
import 'package:nurtory/l10n/l10n.dart';

class PumpScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<PumpScreen> createState() => _PumpScreenState();
}

class _PumpScreenState extends ConsumerState<PumpScreen>
    with LogScreenState<PumpScreen, PumpEntry> {
  @override
  LogTime loggedAtOf(PumpEntry log) => log.loggedAt;

  @override
  Future<PumpEntry?> showForm({PumpEntry? initial}) =>
      showPumpForm(context, initial: initial);

  @override
  String shareTextOf(PumpEntry log) =>
      context.l10n.pumpShareText(log, context.formats);

  @override
  Future<void> deleteLog(PumpEntry log) async {
    await ref.read(pumpRepositoryProvider)?.delete(log.id);
  }

  @override
  String deletedMessageOf(PumpEntry log) => context.l10n.pumpDeleted;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formats = context.formats;
    final tone = context.appColors.pump;
    Widget message(String text) =>
        EmptyState(icon: AppIcons.pump, tone: tone, message: text);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navPump)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.pumpAdd,
        onPressed: open,
        child: const Icon(Icons.add),
      ),
      body: switch (ref.watch(pumpsByDateProvider)) {
        AsyncValue(value: final pumps?) when pumps.isEmpty => message(
          l10n.pumpEmpty,
        ),
        AsyncValue(value: final pumps?) => LogDayView<PumpEntry>(
          pumps,
          loggedAt: loggedAtOf,
          icon: AppIcons.pump,
          tone: tone,
          lastDetails: (pump) => l10n.pumpAmount(pump, formats),
          // Like the web history: "Pompa", then the amount.
          cardTitle: (_) => l10n.navPump,
          cardDetails: (pump) => l10n.pumpAmount(pump, formats),
          summary: (view) => PumpSummaryCard(
            view.logs,
            countLabel: l10n.pumpCount(
              view.period,
              chosenDay: view.chosenDay,
              today: view.today,
              formats: formats,
            ),
            picker: view.picker,
            chart: view.chart,
          ),
          chartTitle: l10n.pumpChartTitle,
          chartHint: l10n.pumpChartHint,
          chartPoint: l10n.pumpChartPoint,
          chosenDay: chosenDay,
          onChosen: choose,
          period: period,
          onPeriodChanged: changePeriod,
          onEdit: open,
          onAction: act,
        ),
        AsyncError() => message(l10n.pumpLoadError),
        // Reading from the phone takes a moment, too short for a spinner.
        _ => const SizedBox.shrink(),
      },
    );
  }
}
