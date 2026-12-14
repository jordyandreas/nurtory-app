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
  String get greetingMorning => 'Good morning';

  @override
  String get asleepNow => 'Asleep now';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get amountLabel => 'Amount';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailInvalid => 'This email doesn\'t look right';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get feedSaved => 'Milk saved';

  @override
  String get previewSubtitle => 'Theme preview';

  @override
  String get previewForm => 'Form';

  @override
  String get previewDisabled => 'Disabled';
}
