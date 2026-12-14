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
  String get feedLoadError => 'Couldn\'t load the milk log.';

  @override
  String get feedNursing => 'Nursing';

  @override
  String get feedBreastMilk => 'Bottled breast milk';

  @override
  String get feedFormula => 'Formula';

  @override
  String get feedSideLeft => 'Left';

  @override
  String get feedSideRight => 'Right';

  @override
  String get feedSideBoth => 'Both';

  @override
  String feedMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String feedAmount(String amount) {
    return '$amount ml';
  }

  @override
  String get logDate => 'Date';

  @override
  String get logTime => 'Time';

  @override
  String get logSaveError => 'Not saved. Try again.';

  @override
  String get feedAdd => 'Log milk';

  @override
  String get feedSaved => 'Milk logged';

  @override
  String get feedSideLabel => 'Side';

  @override
  String get feedMinutesLabel => 'Minutes';

  @override
  String get feedMinutesHint => 'e.g. 15';

  @override
  String feedMinutesShort(String minutes) {
    return '${minutes}m';
  }

  @override
  String get feedAmountLabel => 'Amount (ml)';

  @override
  String get feedAmountHint => 'e.g. 90';

  @override
  String get diaperEmpty => 'No diapers logged yet.';

  @override
  String get pumpEmpty => 'No pumps logged yet.';

  @override
  String get sleepEmpty => 'No sleep logged yet.';

  @override
  String get homeEmpty => 'Nothing logged yet.';

  @override
  String get authSignIn => 'Log in';

  @override
  String get authSignUp => 'Sign up';

  @override
  String get authCreateAccount => 'Create account';

  @override
  String get authEmail => 'Email';

  @override
  String get authEmailInvalid => 'Enter a valid email.';

  @override
  String get authPassword => 'Password';

  @override
  String get authPasswordHint => 'At least 6 characters';

  @override
  String get authPasswordShort => 'Use at least 6 characters.';

  @override
  String get authShowPassword => 'Show password';

  @override
  String get authHidePassword => 'Hide password';

  @override
  String get authConfirmEmail => 'Check your email to confirm the account.';

  @override
  String get authErrorCredentials => 'Wrong email or password.';

  @override
  String get authErrorEmailTaken =>
      'This email already has an account. Try logging in.';

  @override
  String get authErrorWeakPassword =>
      'This password is too weak. Try another one.';

  @override
  String get authErrorTooMany =>
      'Too many attempts. Wait a moment, then try again.';

  @override
  String get authErrorNetwork =>
      'Can\'t connect. Check your internet, then try again.';

  @override
  String get authErrorUnknown => 'Something went wrong. Try again.';

  @override
  String get accountTitle => 'Account';

  @override
  String get accountSignOut => 'Log out';
}
