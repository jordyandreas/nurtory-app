import 'package:material_ui/material_ui.dart';
import 'package:nurtory/l10n/generated/app_localizations.dart';

export 'package:nurtory/l10n/generated/app_localizations.dart';

/// Use this instead of `AppLocalizations.localizationsDelegates`. The generated
/// list translates the widgets in the Flutter SDK, but this app takes its
/// Material widgets from the separate `material_ui` package.
const appLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
];

extension AppLocalizationsContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
