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
  String get feedAmountLabel => 'Amount (ml)';

  @override
  String get feedAmountHint => 'e.g. 90';

  @override
  String get logLast => 'Last';

  @override
  String logAgo(String duration) {
    return '$duration ago';
  }

  @override
  String logYesterday(String time) {
    return 'Yesterday $time';
  }

  @override
  String logDaysAgo(String days, String time) {
    return '$days days ago · $time';
  }

  @override
  String logCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count logs',
      one: '1 log',
    );
    return '$_temp0';
  }

  @override
  String get logEmptyDay => 'Nothing logged on this day.';

  @override
  String durationMinutes(String minutes) {
    return '${minutes}m';
  }

  @override
  String durationHours(String hours) {
    return '${hours}h';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get intervalAverage => 'Average';

  @override
  String get intervalShortest => 'Shortest';

  @override
  String get intervalLongest => 'Longest';

  @override
  String get feedSummaryTitle => 'Milk summary';

  @override
  String get feedSummaryTotal => 'Bottle total';

  @override
  String get feedSummaryAverage => 'Bottle average';

  @override
  String get feedIntervalTitle => 'Time between feeds';

  @override
  String get cancel => 'Cancel';

  @override
  String get logActions => 'Options';

  @override
  String get logShare => 'Send to WhatsApp';

  @override
  String get logEdit => 'Edit';

  @override
  String get logDelete => 'Delete';

  @override
  String get logDeleteTitle => 'Delete this entry?';

  @override
  String get logDeleteBody => 'Deleted entries can\'t be restored.';

  @override
  String get logDeleteError => 'Not deleted. Try again.';

  @override
  String get logSaveChanges => 'Save changes';

  @override
  String get shareWhatsApp => 'WhatsApp';

  @override
  String get shareFailed => 'WhatsApp couldn\'t be opened.';

  @override
  String get feedEdit => 'Edit milk';

  @override
  String get feedUpdated => 'Milk updated';

  @override
  String get feedDeleted => 'Milk deleted';

  @override
  String signOutUnsentTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries not sent yet',
      one: '1 entry not sent yet',
    );
    return '$_temp0';
  }

  @override
  String signOutUnsentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'If you log out now, they are removed from this phone and can\'t be restored.',
      one: 'If you log out now, it is removed from this phone and can\'t be restored.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'Log out anyway';

  @override
  String get diaperEmpty => 'No diapers logged yet.';

  @override
  String get pumpEmpty => 'No pumps logged yet.';

  @override
  String get pumpAdd => 'Log pump';

  @override
  String get pumpEdit => 'Edit pump';

  @override
  String get pumpSaved => 'Pump logged';

  @override
  String get pumpUpdated => 'Pump updated';

  @override
  String get pumpAmountLabel => 'Amount (ml)';

  @override
  String get pumpAmountHint => 'e.g. 90';

  @override
  String get sleepEmpty => 'No sleep logged yet.';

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

  @override
  String get today => 'Today';

  @override
  String periodLastDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get periodSpan => 'Date range';

  @override
  String get periodChange => 'Choose summary period';

  @override
  String get periodHint => 'The totals below use this period.';

  @override
  String get feedCountToday => 'feeds today';

  @override
  String feedCountOnDay(String date) {
    return 'feeds on $date';
  }

  @override
  String feedCountLastDays(int count) {
    return 'feeds in the last $count days';
  }

  @override
  String feedCountSpan(String from, String to) {
    return 'feeds $from – $to';
  }

  @override
  String get chartEmpty => 'Nothing logged in this period yet.';

  @override
  String get chartTapHint => 'Tap a point to see that day\'s value.';

  @override
  String get feedChartTitle => 'Daily feeds';

  @override
  String get feedChartHint =>
      'Each point is one day. A higher point means more feeds logged that day.';

  @override
  String feedChartPoint(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feeds',
      one: '1 feed',
    );
    return '$_temp0 on $date';
  }

  @override
  String get pumpLoadError => 'Couldn\'t load the pump log.';

  @override
  String get pumpDeleted => 'Pump removed';

  @override
  String get pumpSummaryTitle => 'Pumping summary';

  @override
  String get pumpSummaryTotal => 'Total';

  @override
  String get pumpSummaryAverage => 'Average';

  @override
  String get pumpIntervalTitle => 'Time between pumps';

  @override
  String get pumpCountToday => 'sessions today';

  @override
  String pumpCountOnDay(String date) {
    return 'sessions on $date';
  }

  @override
  String pumpCountLastDays(int count) {
    return 'sessions in the last $count days';
  }

  @override
  String pumpCountSpan(String from, String to) {
    return 'sessions $from – $to';
  }

  @override
  String get pumpChartTitle => 'Daily pumps';

  @override
  String get pumpChartHint =>
      'Each point is one day. A higher point means more pumps logged that day.';

  @override
  String pumpChartPoint(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pumps',
      one: '1 pump',
    );
    return '$_temp0 on $date';
  }

  @override
  String get sleepAdd => 'Log sleep';

  @override
  String get sleepEdit => 'Edit sleep';

  @override
  String get sleepMomentLabel => 'Log time';

  @override
  String get sleepMomentSleep => 'Fell asleep';

  @override
  String get sleepMomentWake => 'Woke up';

  @override
  String get sleepSaveSleep => 'Log sleep';

  @override
  String get sleepSaveWake => 'Log wake-up';

  @override
  String get sleepInFuture => 'The time cannot be later than now.';

  @override
  String get sleepStartDate => 'Sleep date';

  @override
  String get sleepStart => 'Fell asleep';

  @override
  String get sleepEndDate => 'Wake date';

  @override
  String get sleepEnd => 'Woke up';

  @override
  String sleepDurationPreview(String duration) {
    return 'Slept for $duration';
  }

  @override
  String sleepAsleepSince(String time) {
    return 'Asleep since $time';
  }

  @override
  String get sleepForgotWake =>
      'Over 14 hours. Forgot to log the wake-up? Choose Woke up and set the time.';

  @override
  String sleepStarted(String time) {
    return 'Sleep started at $time';
  }

  @override
  String sleepWoke(String time) {
    return 'Wake-up logged at $time';
  }

  @override
  String get sleepUpdated => 'Sleep updated';

  @override
  String get sleepLoadError => 'Couldn\'t load the sleep log.';

  @override
  String get sleepDeleted => 'Sleep removed';

  @override
  String get sleepLastSleep => 'Last asleep';

  @override
  String get sleepLastWake => 'Last awake';

  @override
  String sleepOngoingFor(String duration) {
    return 'Asleep now - $duration';
  }

  @override
  String sleepOngoingExtra(String duration) {
    return '+$duration in progress';
  }

  @override
  String sleepDurationUntilMidnight(String duration) {
    return 'Slept $duration until 00:00';
  }

  @override
  String sleepDurationSinceMidnight(String duration) {
    return 'Slept $duration since 00:00';
  }

  @override
  String get sleepSummaryTitle => 'Sleep summary';

  @override
  String get sleepSummaryTotal => 'Total sleep';

  @override
  String get sleepSummaryAwake => 'Total awake';

  @override
  String get sleepSummaryLongest => 'Longest sleep';

  @override
  String get sleepSummaryAverage => 'Average per session';

  @override
  String get sleepCountToday => 'sessions today';

  @override
  String sleepCountOnDay(String date) {
    return 'sessions on $date';
  }

  @override
  String sleepCountLastDays(int count) {
    return 'sessions in the last $count days';
  }

  @override
  String sleepCountSpan(String from, String to) {
    return 'sessions $from – $to';
  }

  @override
  String get sleepChartTitle => 'Daily sleep';

  @override
  String get sleepChartHint =>
      'Each point is one day. A higher point means more sleep logged that day.';

  @override
  String sleepChartPoint(String duration, String date) {
    return '$duration on $date';
  }

  @override
  String get homeGreetingMorning => 'Good Morning';

  @override
  String get homeGreetingAfternoon => 'Good Afternoon';

  @override
  String get homeGreetingEvening => 'Good Evening';

  @override
  String get homeGreetingNight => 'Good Night';

  @override
  String get homeActivityTitle => 'Today\'s activity';

  @override
  String get homeActivityHint => 'A quick summary of today\'s logs.';

  @override
  String homeActivityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count activities',
      one: '1 activity',
    );
    return '$_temp0';
  }

  @override
  String homeFeedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feeds',
      one: '1 feed',
    );
    return '$_temp0';
  }

  @override
  String homePumpCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pumps',
      one: '1 pump',
    );
    return '$_temp0';
  }

  @override
  String homeMlTotal(String ml) {
    return '$ml ml total';
  }

  @override
  String get sleepAsleepNow => 'Asleep now';

  @override
  String sleepForDuration(String duration) {
    return 'for $duration';
  }

  @override
  String get homeTimelineTitle => 'Today';

  @override
  String get homeTimelineEmpty => 'Nothing logged today yet.';

  @override
  String get homeFilterAll => 'All';

  @override
  String get homeFilterLabel => 'Show kind of log';

  @override
  String get homeFilterEmptyFeed => 'No milk logged on this day.';

  @override
  String get homeFilterEmptyPump => 'No pumps logged on this day.';

  @override
  String get homeFilterEmptySleep => 'No sleep logged on this day.';
}
