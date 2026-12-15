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
  String get feedLoadError => 'Catatan susu tidak bisa dimuat.';

  @override
  String get feedNursing => 'Menyusui';

  @override
  String get feedBreastMilk => 'ASI botol';

  @override
  String get feedFormula => 'Sufor';

  @override
  String get feedSideLeft => 'Kiri';

  @override
  String get feedSideRight => 'Kanan';

  @override
  String get feedSideBoth => 'Keduanya';

  @override
  String feedMinutes(String minutes) {
    return '$minutes menit';
  }

  @override
  String feedAmount(String amount) {
    return '$amount ml';
  }

  @override
  String get logDate => 'Tanggal';

  @override
  String get logTime => 'Jam';

  @override
  String get logSaveError => 'Catatan tidak tersimpan. Coba lagi.';

  @override
  String get feedAdd => 'Catat susu';

  @override
  String get feedSaved => 'Susu tercatat';

  @override
  String get feedSideLabel => 'Sisi';

  @override
  String get feedMinutesLabel => 'Menit';

  @override
  String get feedMinutesHint => 'cth. 15';

  @override
  String feedMinutesShort(String minutes) {
    return '${minutes}m';
  }

  @override
  String get feedAmountLabel => 'Jumlah (ml)';

  @override
  String get feedAmountHint => 'cth. 90';

  @override
  String get diaperEmpty => 'Belum ada catatan popok.';

  @override
  String get pumpEmpty => 'Belum ada catatan pompa.';

  @override
  String get sleepEmpty => 'Belum ada catatan tidur.';

  @override
  String get homeEmpty => 'Belum ada catatan.';

  @override
  String get authSignIn => 'Masuk';

  @override
  String get authSignUp => 'Daftar';

  @override
  String get authCreateAccount => 'Buat akun';

  @override
  String get authEmail => 'Email';

  @override
  String get authEmailInvalid => 'Masukkan email yang valid.';

  @override
  String get authPassword => 'Kata sandi';

  @override
  String get authPasswordHint => 'Minimal 6 karakter';

  @override
  String get authPasswordShort => 'Minimal 6 karakter.';

  @override
  String get authShowPassword => 'Tampilkan kata sandi';

  @override
  String get authHidePassword => 'Sembunyikan kata sandi';

  @override
  String get authConfirmEmail => 'Cek email untuk mengaktifkan akun.';

  @override
  String get authErrorCredentials => 'Email atau kata sandi salah.';

  @override
  String get authErrorEmailTaken => 'Email ini sudah terdaftar. Coba masuk.';

  @override
  String get authErrorWeakPassword =>
      'Kata sandi ini terlalu lemah. Coba yang lain.';

  @override
  String get authErrorTooMany =>
      'Terlalu banyak percobaan. Tunggu sebentar, lalu coba lagi.';

  @override
  String get authErrorNetwork =>
      'Tidak bisa terhubung. Cek internet, lalu coba lagi.';

  @override
  String get authErrorUnknown => 'Ada yang salah. Coba lagi.';

  @override
  String get accountTitle => 'Akun';

  @override
  String get accountSignOut => 'Keluar';
}
