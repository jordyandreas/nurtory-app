import 'dart:ui';

import 'package:nurtory/core/preferences/preferences.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_language.g.dart';

enum AppLanguage {
  /// Follow the phone's language.
  system(null),
  indonesian(Locale('id')),
  english(Locale('en'));

  new(this.locale);

  final Locale? locale;
}

@Riverpod(keepAlive: true)
class AppLanguageController extends _$AppLanguageController {
  static const storageKey = 'language';

  @override
  AppLanguage build() {
    final stored = ref.watch(preferencesProvider).getString(storageKey);
    return AppLanguage.values.firstWhere(
      (language) => language.name == stored,
      orElse: () => AppLanguage.system,
    );
  }

  Future<void> select(AppLanguage language) async {
    state = language;
    await ref.read(preferencesProvider).setString(storageKey, language.name);
  }
}
