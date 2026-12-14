import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/language/language_button.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/empty_state.dart';
import 'package:nurtory/features/auth/presentation/account_button.dart';
import 'package:nurtory/l10n/l10n.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Nurtory'),
      actions: const [LanguageButton(), AccountButton()],
    ),
    body: EmptyState(
      icon: AppIcons.home,
      tone: context.appColors.lilac,
      message: context.l10n.homeEmpty,
    ),
  );
}
