import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/language/app_language.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/l10n/l10n.dart';

class LanguageButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => IconButton(
    icon: const Icon(Icons.language),
    tooltip: context.l10n.languageTitle,
    onPressed: () => showModalBottomSheet<void>(
      context: context,
      // Cover the bottom bar, so no tab can be tapped behind the sheet.
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const _LanguageSheet(),
    ),
  );
}

class _LanguageSheet extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: Gap.lg),
        child: RadioGroup<AppLanguage>(
          groupValue: ref.watch(appLanguageControllerProvider),
          onChanged: (language) async {
            if (language == null) return;
            Navigator.pop(context);
            await ref
                .read(appLanguageControllerProvider.notifier)
                .select(language);
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Gap.lg,
                  vertical: Gap.sm,
                ),
                child: Text(
                  l10n.languageTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              for (final language in AppLanguage.values)
                RadioListTile(
                  value: language,
                  title: Text(
                    // Each language is written in itself, so people can find
                    // theirs even when the app is in the other one.
                    switch (language) {
                      AppLanguage.system => l10n.languageSystem,
                      AppLanguage.indonesian => 'Bahasa Indonesia',
                      AppLanguage.english => 'English',
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
