import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/language/app_language.dart';
import 'package:nurtory/app/router/app_router.dart';
import 'package:nurtory/app/sync/sync_providers.dart';
import 'package:nurtory/app/theme/app_theme.dart';
import 'package:nurtory/l10n/l10n.dart';

class NurtoryApp extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keeps syncing while the app is open.
    ref.listen(syncProvider, (_, _) {});

    return MaterialApp.router(
      title: 'Nurtory',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      locale: ref.watch(appLanguageControllerProvider).locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
