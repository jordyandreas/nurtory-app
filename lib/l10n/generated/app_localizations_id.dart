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
  String get greetingMorning => 'Selamat pagi';

  @override
  String get asleepNow => 'Sedang tidur';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '${hours}j ${minutes}m';
  }

  @override
  String get amountLabel => 'Jumlah';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailInvalid => 'Email belum benar';

  @override
  String get save => 'Simpan';

  @override
  String get cancel => 'Batal';

  @override
  String get feedSaved => 'Susu tersimpan';

  @override
  String get previewSubtitle => 'Contoh tampilan tema';

  @override
  String get previewForm => 'Form';

  @override
  String get previewDisabled => 'Tidak aktif';
}
