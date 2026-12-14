// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSystem => 'Use phone language';

  @override
  String get navHome => 'Home';

  @override
  String get navFeed => 'Milk';

  @override
  String get navDiaper => 'Diapers';

  @override
  String get navPump => 'Pump';

  @override
  String get navSleep => 'Sleep';

  @override
  String get feedEmpty => 'No milk logged yet.';

  @override
  String get diaperEmpty => 'No diapers logged yet.';

  @override
  String get pumpEmpty => 'No pumps logged yet.';

  @override
  String get sleepEmpty => 'No sleep logged yet.';

  @override
  String get homeEmpty => 'Nothing logged yet.';
}
