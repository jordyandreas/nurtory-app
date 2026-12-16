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
  String get feedAmountLabel => 'Jumlah (ml)';

  @override
  String get feedAmountHint => 'cth. 90';

  @override
  String get logLast => 'Terakhir';

  @override
  String logAgo(String duration) {
    return '$duration lalu';
  }

  @override
  String logYesterday(String time) {
    return 'Kemarin $time';
  }

  @override
  String logDaysAgo(String days, String time) {
    return '$days hari lalu · $time';
  }

  @override
  String logCount(int count) {
    return '$count catatan';
  }

  @override
  String get logEmptyDay => 'Belum ada catatan pada tanggal ini.';

  @override
  String durationMinutes(String minutes) {
    return '${minutes}m';
  }

  @override
  String durationHours(String hours) {
    return '${hours}j';
  }

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '${hours}j ${minutes}m';
  }

  @override
  String get intervalAverage => 'Rata-rata';

  @override
  String get intervalShortest => 'Terpendek';

  @override
  String get intervalLongest => 'Terpanjang';

  @override
  String get feedSummaryTitle => 'Ringkasan susu';

  @override
  String get feedSummaryTotal => 'Total botol';

  @override
  String get feedSummaryAverage => 'Rata-rata botol';

  @override
  String get feedIntervalTitle => 'Jarak antar minum';

  @override
  String get cancel => 'Batal';

  @override
  String get logActions => 'Pilihan';

  @override
  String get logShare => 'Kirim ke WhatsApp';

  @override
  String get logEdit => 'Ubah';

  @override
  String get logDelete => 'Hapus';

  @override
  String get logDeleteTitle => 'Hapus catatan ini?';

  @override
  String get logDeleteBody => 'Catatan yang dihapus tidak bisa dikembalikan.';

  @override
  String get logDeleteError => 'Catatan tidak terhapus. Coba lagi.';

  @override
  String get logSaveChanges => 'Simpan perubahan';

  @override
  String get shareWhatsApp => 'WhatsApp';

  @override
  String get shareFailed => 'WhatsApp tidak bisa dibuka.';

  @override
  String get feedEdit => 'Ubah susu';

  @override
  String get feedUpdated => 'Susu diperbarui';

  @override
  String get feedDeleted => 'Susu dihapus';

  @override
  String signOutUnsentTitle(int count) {
    return '$count catatan belum terkirim';
  }

  @override
  String signOutUnsentBody(int count) {
    return 'Kalau keluar sekarang, $count catatan itu terhapus dari HP ini dan tidak bisa dikembalikan.';
  }

  @override
  String get signOutAnyway => 'Tetap keluar';

  @override
  String get diaperEmpty => 'Belum ada catatan popok.';

  @override
  String get pumpEmpty => 'Belum ada catatan pompa.';

  @override
  String get pumpAdd => 'Catat pompa';

  @override
  String get pumpEdit => 'Ubah pompa';

  @override
  String get pumpSaved => 'Pompa tercatat';

  @override
  String get pumpUpdated => 'Pompa diperbarui';

  @override
  String get pumpAmountLabel => 'Jumlah (ml)';

  @override
  String get pumpAmountHint => 'cth. 90';

  @override
  String get sleepEmpty => 'Belum ada catatan tidur.';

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

  @override
  String get today => 'Hari ini';

  @override
  String periodLastDays(int count) {
    return '$count hari';
  }

  @override
  String get periodSpan => 'Rentang tanggal';

  @override
  String get periodChange => 'Pilih periode ringkasan';

  @override
  String get periodHint => 'Total di bawah memakai periode ini.';

  @override
  String get feedCountToday => 'minum hari ini';

  @override
  String feedCountOnDay(String date) {
    return 'minum $date';
  }

  @override
  String feedCountLastDays(int count) {
    return 'minum dalam $count hari terakhir';
  }

  @override
  String feedCountSpan(String from, String to) {
    return 'minum $from – $to';
  }

  @override
  String get chartEmpty => 'Belum ada catatan pada periode ini.';

  @override
  String get chartTapHint => 'Ketuk titik untuk melihat nilai hari itu.';

  @override
  String get feedChartTitle => 'Minum harian';

  @override
  String get feedChartHint =>
      'Setiap titik adalah satu hari. Titik lebih tinggi berarti lebih banyak catatan susu hari itu.';

  @override
  String feedChartPoint(int count, String date) {
    return '$count minum pada $date';
  }

  @override
  String get pumpLoadError => 'Catatan pompa tidak bisa dimuat.';

  @override
  String get pumpDeleted => 'Pompa dihapus';

  @override
  String get pumpSummaryTitle => 'Ringkasan pompa';

  @override
  String get pumpSummaryTotal => 'Total';

  @override
  String get pumpSummaryAverage => 'Rata-rata';

  @override
  String get pumpIntervalTitle => 'Jarak antar pompa';

  @override
  String get pumpCountToday => 'sesi hari ini';

  @override
  String pumpCountOnDay(String date) {
    return 'sesi $date';
  }

  @override
  String pumpCountLastDays(int count) {
    return 'sesi dalam $count hari terakhir';
  }

  @override
  String pumpCountSpan(String from, String to) {
    return 'sesi $from – $to';
  }

  @override
  String get pumpChartTitle => 'Pompa harian';

  @override
  String get pumpChartHint =>
      'Setiap titik adalah satu hari. Titik lebih tinggi berarti lebih banyak sesi pompa hari itu.';

  @override
  String pumpChartPoint(int count, String date) {
    return '$count pompa pada $date';
  }

  @override
  String get sleepAdd => 'Catat tidur';

  @override
  String get sleepEdit => 'Ubah tidur';

  @override
  String get sleepMomentLabel => 'Catat waktu';

  @override
  String get sleepMomentSleep => 'Tidur';

  @override
  String get sleepMomentWake => 'Bangun';

  @override
  String get sleepSaveSleep => 'Catat tidur';

  @override
  String get sleepSaveWake => 'Catat bangun';

  @override
  String get sleepInFuture => 'Waktu tidak boleh melewati jam sekarang.';

  @override
  String get sleepStartDate => 'Tanggal tidur';

  @override
  String get sleepStart => 'Jam tidur';

  @override
  String get sleepEndDate => 'Tanggal bangun';

  @override
  String get sleepEnd => 'Jam bangun';

  @override
  String sleepDurationPreview(String duration) {
    return 'Durasi tidur: $duration';
  }

  @override
  String sleepAsleepSince(String time) {
    return 'Sedang tidur sejak $time';
  }

  @override
  String get sleepForgotWake =>
      'Sudah lebih dari 14 jam. Lupa catat bangun? Pilih Bangun, lalu isi jamnya.';

  @override
  String sleepStarted(String time) {
    return 'Tidur dimulai $time';
  }

  @override
  String sleepWoke(String time) {
    return 'Bangun tercatat $time';
  }

  @override
  String get sleepUpdated => 'Tidur diperbarui';

  @override
  String get sleepLoadError => 'Catatan tidur tidak bisa dimuat.';

  @override
  String get sleepDeleted => 'Tidur dihapus';

  @override
  String get sleepLastSleep => 'Terakhir tidur';

  @override
  String get sleepLastWake => 'Terakhir bangun';

  @override
  String sleepOngoingFor(String duration) {
    return 'Sedang tidur - $duration';
  }

  @override
  String sleepOngoingExtra(String duration) {
    return '+$duration sedang berjalan';
  }

  @override
  String sleepDurationUntilMidnight(String duration) {
    return 'Durasi tidur s/d 00:00: $duration';
  }

  @override
  String sleepDurationSinceMidnight(String duration) {
    return 'Durasi tidur sejak 00:00: $duration';
  }

  @override
  String get sleepSummaryTitle => 'Ringkasan tidur';

  @override
  String get sleepSummaryTotal => 'Total tidur';

  @override
  String get sleepSummaryAwake => 'Total bangun';

  @override
  String get sleepSummaryLongest => 'Tidur terlama';

  @override
  String get sleepSummaryAverage => 'Rata-rata per sesi';

  @override
  String get sleepCountToday => 'sesi hari ini';

  @override
  String sleepCountOnDay(String date) {
    return 'sesi $date';
  }

  @override
  String sleepCountLastDays(int count) {
    return 'sesi dalam $count hari terakhir';
  }

  @override
  String sleepCountSpan(String from, String to) {
    return 'sesi $from – $to';
  }

  @override
  String get sleepChartTitle => 'Tidur harian';

  @override
  String get sleepChartHint =>
      'Setiap titik adalah satu hari. Titik lebih tinggi berarti tidur lebih lama hari itu.';

  @override
  String sleepChartPoint(String duration, String date) {
    return '$duration pada $date';
  }

  @override
  String get homeGreetingMorning => 'Selamat pagi';

  @override
  String get homeGreetingAfternoon => 'Selamat siang';

  @override
  String get homeGreetingEvening => 'Selamat sore';

  @override
  String get homeGreetingNight => 'Selamat malam';

  @override
  String get homeActivityTitle => 'Aktivitas hari ini';

  @override
  String get homeActivityHint => 'Ringkasan singkat catatan hari ini.';

  @override
  String homeActivityCount(int count) {
    return '$count aktivitas';
  }

  @override
  String homeFeedCount(int count) {
    return '$count minum';
  }

  @override
  String homePumpCount(int count) {
    return '$count pompa';
  }

  @override
  String homeMlTotal(String ml) {
    return 'total $ml ml';
  }

  @override
  String get sleepAsleepNow => 'Sedang tidur';

  @override
  String sleepForDuration(String duration) {
    return 'selama $duration';
  }

  @override
  String get homeTimelineTitle => 'Hari ini';

  @override
  String get homeTimelineEmpty => 'Belum ada catatan hari ini.';

  @override
  String get homeFilterAll => 'Semua';

  @override
  String get homeFilterLabel => 'Tampilkan jenis catatan';

  @override
  String get homeFilterEmptyFeed => 'Belum ada susu pada tanggal ini.';

  @override
  String get homeFilterEmptyPump => 'Belum ada pompa pada tanggal ini.';

  @override
  String get homeFilterEmptySleep => 'Belum ada tidur pada tanggal ini.';
}
