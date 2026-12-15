import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/empty_state.dart';
import 'package:nurtory/features/sleep/presentation/sleep_form.dart';
import 'package:nurtory/l10n/l10n.dart';

// The full screen comes with the summary and the history.
class SleepScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.navSleep)),
    floatingActionButton: FloatingActionButton(
      tooltip: context.l10n.sleepAdd,
      onPressed: () => showSleepForm(context),
      child: const Icon(Icons.add),
    ),
    body: EmptyState(
      icon: AppIcons.sleep,
      tone: context.appColors.sleep,
      message: context.l10n.sleepEmpty,
    ),
  );
}
