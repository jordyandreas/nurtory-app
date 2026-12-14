import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/empty_state.dart';
import 'package:nurtory/l10n/l10n.dart';

class DiaperScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.navDiaper)),
    body: EmptyState(
      icon: AppIcons.diaper,
      tone: context.appColors.diaper,
      message: context.l10n.diaperEmpty,
    ),
  );
}
