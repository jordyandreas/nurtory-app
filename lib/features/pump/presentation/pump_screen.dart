import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/empty_state.dart';
import 'package:nurtory/features/pump/presentation/pump_form.dart';
import 'package:nurtory/l10n/l10n.dart';

class PumpScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.navPump)),
    floatingActionButton: FloatingActionButton(
      tooltip: context.l10n.pumpAdd,
      onPressed: () => showPumpForm(context),
      child: const Icon(Icons.add),
    ),
    body: EmptyState(
      icon: AppIcons.pump,
      tone: context.appColors.pump,
      message: context.l10n.pumpEmpty,
    ),
  );
}
