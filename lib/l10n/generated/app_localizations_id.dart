// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get languageTitle => 'Bahasa';

  @override
  String get languageSystem => 'Ikuti HP';

  @override
  String get navHome => 'Beranda';

  @override
  String get navFeed => 'Susu';

  @override
  String get navDiaper => 'Popok';

  @override
  String get navPump => 'Pompa';

  @override
  String get navSleep => 'Tidur';

  @override
  String get feedEmpty => 'Belum ada catatan susu.';

  @override
  String get diaperEmpty => 'Belum ada catatan popok.';

  @override
  String get pumpEmpty => 'Belum ada catatan pompa.';

  @override
  String get sleepEmpty => 'Belum ada catatan tidur.';

  @override
  String get homeEmpty => 'Belum ada catatan.';
}
