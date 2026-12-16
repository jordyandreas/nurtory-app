import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('id'),
    Locale('en'),
  ];

  /// No description provided for @languageTitle.
  ///
  /// In id, this message translates to:
  /// **'Bahasa'**
  String get languageTitle;

  /// No description provided for @languageSystem.
  ///
  /// In id, this message translates to:
  /// **'Ikuti HP'**
  String get languageSystem;

  /// No description provided for @navHome.
  ///
  /// In id, this message translates to:
  /// **'Beranda'**
  String get navHome;

  /// No description provided for @navFeed.
  ///
  /// In id, this message translates to:
  /// **'Susu'**
  String get navFeed;

  /// No description provided for @navDiaper.
  ///
  /// In id, this message translates to:
  /// **'Popok'**
  String get navDiaper;

  /// No description provided for @navPump.
  ///
  /// In id, this message translates to:
  /// **'Pompa'**
  String get navPump;

  /// No description provided for @navSleep.
  ///
  /// In id, this message translates to:
  /// **'Tidur'**
  String get navSleep;

  /// No description provided for @feedEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada catatan susu.'**
  String get feedEmpty;

  /// No description provided for @feedLoadError.
  ///
  /// In id, this message translates to:
  /// **'Catatan susu tidak bisa dimuat.'**
  String get feedLoadError;

  /// No description provided for @feedNursing.
  ///
  /// In id, this message translates to:
  /// **'Menyusui'**
  String get feedNursing;

  /// No description provided for @feedBreastMilk.
  ///
  /// In id, this message translates to:
  /// **'ASI botol'**
  String get feedBreastMilk;

  /// No description provided for @feedFormula.
  ///
  /// In id, this message translates to:
  /// **'Sufor'**
  String get feedFormula;

  /// No description provided for @feedSideLeft.
  ///
  /// In id, this message translates to:
  /// **'Kiri'**
  String get feedSideLeft;

  /// No description provided for @feedSideRight.
  ///
  /// In id, this message translates to:
  /// **'Kanan'**
  String get feedSideRight;

  /// No description provided for @feedSideBoth.
  ///
  /// In id, this message translates to:
  /// **'Keduanya'**
  String get feedSideBoth;

  /// No description provided for @feedMinutes.
  ///
  /// In id, this message translates to:
  /// **'{minutes} menit'**
  String feedMinutes(String minutes);

  /// No description provided for @feedAmount.
  ///
  /// In id, this message translates to:
  /// **'{amount} ml'**
  String feedAmount(String amount);

  /// No description provided for @logDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal'**
  String get logDate;

  /// No description provided for @logTime.
  ///
  /// In id, this message translates to:
  /// **'Jam'**
  String get logTime;

  /// No description provided for @logSaveError.
  ///
  /// In id, this message translates to:
  /// **'Catatan tidak tersimpan. Coba lagi.'**
  String get logSaveError;

  /// No description provided for @feedAdd.
  ///
  /// In id, this message translates to:
  /// **'Catat susu'**
  String get feedAdd;

  /// No description provided for @feedSaved.
  ///
  /// In id, this message translates to:
  /// **'Susu tercatat'**
  String get feedSaved;

  /// No description provided for @feedSideLabel.
  ///
  /// In id, this message translates to:
  /// **'Sisi'**
  String get feedSideLabel;

  /// No description provided for @feedMinutesLabel.
  ///
  /// In id, this message translates to:
  /// **'Menit'**
  String get feedMinutesLabel;

  /// No description provided for @feedMinutesHint.
  ///
  /// In id, this message translates to:
  /// **'cth. 15'**
  String get feedMinutesHint;

  /// No description provided for @feedAmountLabel.
  ///
  /// In id, this message translates to:
  /// **'Jumlah (ml)'**
  String get feedAmountLabel;

  /// No description provided for @feedAmountHint.
  ///
  /// In id, this message translates to:
  /// **'cth. 90'**
  String get feedAmountHint;

  /// No description provided for @logLast.
  ///
  /// In id, this message translates to:
  /// **'Terakhir'**
  String get logLast;

  /// No description provided for @logAgo.
  ///
  /// In id, this message translates to:
  /// **'{duration} lalu'**
  String logAgo(String duration);

  /// No description provided for @logYesterday.
  ///
  /// In id, this message translates to:
  /// **'Kemarin {time}'**
  String logYesterday(String time);

  /// No description provided for @logDaysAgo.
  ///
  /// In id, this message translates to:
  /// **'{days} hari lalu · {time}'**
  String logDaysAgo(String days, String time);

  /// No description provided for @logCount.
  ///
  /// In id, this message translates to:
  /// **'{count} catatan'**
  String logCount(int count);

  /// No description provided for @logEmptyDay.
  ///
  /// In id, this message translates to:
  /// **'Belum ada catatan pada tanggal ini.'**
  String get logEmptyDay;

  /// No description provided for @durationMinutes.
  ///
  /// In id, this message translates to:
  /// **'{minutes}m'**
  String durationMinutes(String minutes);

  /// No description provided for @durationHours.
  ///
  /// In id, this message translates to:
  /// **'{hours}j'**
  String durationHours(String hours);

  /// No description provided for @durationHoursMinutes.
  ///
  /// In id, this message translates to:
  /// **'{hours}j {minutes}m'**
  String durationHoursMinutes(String hours, String minutes);

  /// No description provided for @intervalAverage.
  ///
  /// In id, this message translates to:
  /// **'Rata-rata'**
  String get intervalAverage;

  /// No description provided for @intervalShortest.
  ///
  /// In id, this message translates to:
  /// **'Terpendek'**
  String get intervalShortest;

  /// No description provided for @intervalLongest.
  ///
  /// In id, this message translates to:
  /// **'Terpanjang'**
  String get intervalLongest;

  /// No description provided for @feedSummaryTitle.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan susu'**
  String get feedSummaryTitle;

  /// No description provided for @feedSummaryTotal.
  ///
  /// In id, this message translates to:
  /// **'Total botol'**
  String get feedSummaryTotal;

  /// No description provided for @feedSummaryAverage.
  ///
  /// In id, this message translates to:
  /// **'Rata-rata botol'**
  String get feedSummaryAverage;

  /// No description provided for @feedIntervalTitle.
  ///
  /// In id, this message translates to:
  /// **'Jarak antar minum'**
  String get feedIntervalTitle;

  /// No description provided for @cancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cancel;

  /// No description provided for @logActions.
  ///
  /// In id, this message translates to:
  /// **'Pilihan'**
  String get logActions;

  /// No description provided for @logShare.
  ///
  /// In id, this message translates to:
  /// **'Kirim ke WhatsApp'**
  String get logShare;

  /// No description provided for @logEdit.
  ///
  /// In id, this message translates to:
  /// **'Ubah'**
  String get logEdit;

  /// No description provided for @logDelete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get logDelete;

  /// No description provided for @logDeleteTitle.
  ///
  /// In id, this message translates to:
  /// **'Hapus catatan ini?'**
  String get logDeleteTitle;

  /// No description provided for @logDeleteBody.
  ///
  /// In id, this message translates to:
  /// **'Catatan yang dihapus tidak bisa dikembalikan.'**
  String get logDeleteBody;

  /// No description provided for @logDeleteError.
  ///
  /// In id, this message translates to:
  /// **'Catatan tidak terhapus. Coba lagi.'**
  String get logDeleteError;

  /// No description provided for @logSaveChanges.
  ///
  /// In id, this message translates to:
  /// **'Simpan perubahan'**
  String get logSaveChanges;

  /// No description provided for @shareWhatsApp.
  ///
  /// In id, this message translates to:
  /// **'WhatsApp'**
  String get shareWhatsApp;

  /// No description provided for @shareFailed.
  ///
  /// In id, this message translates to:
  /// **'WhatsApp tidak bisa dibuka.'**
  String get shareFailed;

  /// No description provided for @feedEdit.
  ///
  /// In id, this message translates to:
  /// **'Ubah susu'**
  String get feedEdit;

  /// No description provided for @feedUpdated.
  ///
  /// In id, this message translates to:
  /// **'Susu diperbarui'**
  String get feedUpdated;

  /// No description provided for @feedDeleted.
  ///
  /// In id, this message translates to:
  /// **'Susu dihapus'**
  String get feedDeleted;

  /// No description provided for @signOutUnsentTitle.
  ///
  /// In id, this message translates to:
  /// **'{count} catatan belum terkirim'**
  String signOutUnsentTitle(int count);

  /// No description provided for @signOutUnsentBody.
  ///
  /// In id, this message translates to:
  /// **'Kalau keluar sekarang, {count} catatan itu terhapus dari HP ini dan tidak bisa dikembalikan.'**
  String signOutUnsentBody(int count);

  /// No description provided for @signOutAnyway.
  ///
  /// In id, this message translates to:
  /// **'Tetap keluar'**
  String get signOutAnyway;

  /// No description provided for @diaperEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada catatan popok.'**
  String get diaperEmpty;

  /// No description provided for @pumpEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada catatan pompa.'**
  String get pumpEmpty;

  /// No description provided for @pumpAdd.
  ///
  /// In id, this message translates to:
  /// **'Catat pompa'**
  String get pumpAdd;

  /// No description provided for @pumpEdit.
  ///
  /// In id, this message translates to:
  /// **'Ubah pompa'**
  String get pumpEdit;

  /// No description provided for @pumpSaved.
  ///
  /// In id, this message translates to:
  /// **'Pompa tercatat'**
  String get pumpSaved;

  /// No description provided for @pumpUpdated.
  ///
  /// In id, this message translates to:
  /// **'Pompa diperbarui'**
  String get pumpUpdated;

  /// No description provided for @pumpAmountLabel.
  ///
  /// In id, this message translates to:
  /// **'Jumlah (ml)'**
  String get pumpAmountLabel;

  /// No description provided for @pumpAmountHint.
  ///
  /// In id, this message translates to:
  /// **'cth. 90'**
  String get pumpAmountHint;

  /// No description provided for @sleepEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada catatan tidur.'**
  String get sleepEmpty;

  /// No description provided for @authSignIn.
  ///
  /// In id, this message translates to:
  /// **'Masuk'**
  String get authSignIn;

  /// No description provided for @authSignUp.
  ///
  /// In id, this message translates to:
  /// **'Daftar'**
  String get authSignUp;

  /// No description provided for @authCreateAccount.
  ///
  /// In id, this message translates to:
  /// **'Buat akun'**
  String get authCreateAccount;

  /// No description provided for @authEmail.
  ///
  /// In id, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authEmailInvalid.
  ///
  /// In id, this message translates to:
  /// **'Masukkan email yang valid.'**
  String get authEmailInvalid;

  /// No description provided for @authPassword.
  ///
  /// In id, this message translates to:
  /// **'Kata sandi'**
  String get authPassword;

  /// No description provided for @authPasswordHint.
  ///
  /// In id, this message translates to:
  /// **'Minimal 6 karakter'**
  String get authPasswordHint;

  /// No description provided for @authPasswordShort.
  ///
  /// In id, this message translates to:
  /// **'Minimal 6 karakter.'**
  String get authPasswordShort;

  /// No description provided for @authShowPassword.
  ///
  /// In id, this message translates to:
  /// **'Tampilkan kata sandi'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In id, this message translates to:
  /// **'Sembunyikan kata sandi'**
  String get authHidePassword;

  /// No description provided for @authConfirmEmail.
  ///
  /// In id, this message translates to:
  /// **'Cek email untuk mengaktifkan akun.'**
  String get authConfirmEmail;

  /// No description provided for @authErrorCredentials.
  ///
  /// In id, this message translates to:
  /// **'Email atau kata sandi salah.'**
  String get authErrorCredentials;

  /// No description provided for @authErrorEmailTaken.
  ///
  /// In id, this message translates to:
  /// **'Email ini sudah terdaftar. Coba masuk.'**
  String get authErrorEmailTaken;

  /// No description provided for @authErrorWeakPassword.
  ///
  /// In id, this message translates to:
  /// **'Kata sandi ini terlalu lemah. Coba yang lain.'**
  String get authErrorWeakPassword;

  /// No description provided for @authErrorTooMany.
  ///
  /// In id, this message translates to:
  /// **'Terlalu banyak percobaan. Tunggu sebentar, lalu coba lagi.'**
  String get authErrorTooMany;

  /// No description provided for @authErrorNetwork.
  ///
  /// In id, this message translates to:
  /// **'Tidak bisa terhubung. Cek internet, lalu coba lagi.'**
  String get authErrorNetwork;

  /// No description provided for @authErrorUnknown.
  ///
  /// In id, this message translates to:
  /// **'Ada yang salah. Coba lagi.'**
  String get authErrorUnknown;

  /// No description provided for @accountTitle.
  ///
  /// In id, this message translates to:
  /// **'Akun'**
  String get accountTitle;

  /// No description provided for @accountSignOut.
  ///
  /// In id, this message translates to:
  /// **'Keluar'**
  String get accountSignOut;

  /// No description provided for @today.
  ///
  /// In id, this message translates to:
  /// **'Hari ini'**
  String get today;

  /// No description provided for @periodLastDays.
  ///
  /// In id, this message translates to:
  /// **'{count} hari'**
  String periodLastDays(int count);

  /// No description provided for @periodSpan.
  ///
  /// In id, this message translates to:
  /// **'Rentang tanggal'**
  String get periodSpan;

  /// No description provided for @periodChange.
  ///
  /// In id, this message translates to:
  /// **'Pilih periode ringkasan'**
  String get periodChange;

  /// No description provided for @periodHint.
  ///
  /// In id, this message translates to:
  /// **'Total di bawah memakai periode ini.'**
  String get periodHint;

  /// No description provided for @feedCountToday.
  ///
  /// In id, this message translates to:
  /// **'minum hari ini'**
  String get feedCountToday;

  /// No description provided for @feedCountOnDay.
  ///
  /// In id, this message translates to:
  /// **'minum {date}'**
  String feedCountOnDay(String date);

  /// No description provided for @feedCountLastDays.
  ///
  /// In id, this message translates to:
  /// **'minum dalam {count} hari terakhir'**
  String feedCountLastDays(int count);

  /// No description provided for @feedCountSpan.
  ///
  /// In id, this message translates to:
  /// **'minum {from} – {to}'**
  String feedCountSpan(String from, String to);

  /// No description provided for @chartEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada catatan pada periode ini.'**
  String get chartEmpty;

  /// No description provided for @chartTapHint.
  ///
  /// In id, this message translates to:
  /// **'Ketuk titik untuk melihat nilai hari itu.'**
  String get chartTapHint;

  /// No description provided for @feedChartTitle.
  ///
  /// In id, this message translates to:
  /// **'Minum harian'**
  String get feedChartTitle;

  /// No description provided for @feedChartHint.
  ///
  /// In id, this message translates to:
  /// **'Setiap titik adalah satu hari. Titik lebih tinggi berarti lebih banyak catatan susu hari itu.'**
  String get feedChartHint;

  /// No description provided for @feedChartPoint.
  ///
  /// In id, this message translates to:
  /// **'{count} minum pada {date}'**
  String feedChartPoint(int count, String date);

  /// No description provided for @pumpLoadError.
  ///
  /// In id, this message translates to:
  /// **'Catatan pompa tidak bisa dimuat.'**
  String get pumpLoadError;

  /// No description provided for @pumpDeleted.
  ///
  /// In id, this message translates to:
  /// **'Pompa dihapus'**
  String get pumpDeleted;

  /// No description provided for @pumpSummaryTitle.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan pompa'**
  String get pumpSummaryTitle;

  /// No description provided for @pumpSummaryTotal.
  ///
  /// In id, this message translates to:
  /// **'Total'**
  String get pumpSummaryTotal;

  /// No description provided for @pumpSummaryAverage.
  ///
  /// In id, this message translates to:
  /// **'Rata-rata'**
  String get pumpSummaryAverage;

  /// No description provided for @pumpIntervalTitle.
  ///
  /// In id, this message translates to:
  /// **'Jarak antar pompa'**
  String get pumpIntervalTitle;

  /// No description provided for @pumpCountToday.
  ///
  /// In id, this message translates to:
  /// **'sesi hari ini'**
  String get pumpCountToday;

  /// No description provided for @pumpCountOnDay.
  ///
  /// In id, this message translates to:
  /// **'sesi {date}'**
  String pumpCountOnDay(String date);

  /// No description provided for @pumpCountLastDays.
  ///
  /// In id, this message translates to:
  /// **'sesi dalam {count} hari terakhir'**
  String pumpCountLastDays(int count);

  /// No description provided for @pumpCountSpan.
  ///
  /// In id, this message translates to:
  /// **'sesi {from} – {to}'**
  String pumpCountSpan(String from, String to);

  /// No description provided for @pumpChartTitle.
  ///
  /// In id, this message translates to:
  /// **'Pompa harian'**
  String get pumpChartTitle;

  /// No description provided for @pumpChartHint.
  ///
  /// In id, this message translates to:
  /// **'Setiap titik adalah satu hari. Titik lebih tinggi berarti lebih banyak sesi pompa hari itu.'**
  String get pumpChartHint;

  /// No description provided for @pumpChartPoint.
  ///
  /// In id, this message translates to:
  /// **'{count} pompa pada {date}'**
  String pumpChartPoint(int count, String date);

  /// No description provided for @sleepAdd.
  ///
  /// In id, this message translates to:
  /// **'Catat tidur'**
  String get sleepAdd;

  /// No description provided for @sleepEdit.
  ///
  /// In id, this message translates to:
  /// **'Ubah tidur'**
  String get sleepEdit;

  /// No description provided for @sleepMomentLabel.
  ///
  /// In id, this message translates to:
  /// **'Catat waktu'**
  String get sleepMomentLabel;

  /// No description provided for @sleepMomentSleep.
  ///
  /// In id, this message translates to:
  /// **'Tidur'**
  String get sleepMomentSleep;

  /// No description provided for @sleepMomentWake.
  ///
  /// In id, this message translates to:
  /// **'Bangun'**
  String get sleepMomentWake;

  /// No description provided for @sleepSaveSleep.
  ///
  /// In id, this message translates to:
  /// **'Catat tidur'**
  String get sleepSaveSleep;

  /// No description provided for @sleepSaveWake.
  ///
  /// In id, this message translates to:
  /// **'Catat bangun'**
  String get sleepSaveWake;

  /// No description provided for @sleepInFuture.
  ///
  /// In id, this message translates to:
  /// **'Waktu tidak boleh melewati jam sekarang.'**
  String get sleepInFuture;

  /// No description provided for @sleepStartDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal tidur'**
  String get sleepStartDate;

  /// No description provided for @sleepStart.
  ///
  /// In id, this message translates to:
  /// **'Jam tidur'**
  String get sleepStart;

  /// No description provided for @sleepEndDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal bangun'**
  String get sleepEndDate;

  /// No description provided for @sleepEnd.
  ///
  /// In id, this message translates to:
  /// **'Jam bangun'**
  String get sleepEnd;

  /// No description provided for @sleepDurationPreview.
  ///
  /// In id, this message translates to:
  /// **'Durasi tidur: {duration}'**
  String sleepDurationPreview(String duration);

  /// No description provided for @sleepAsleepSince.
  ///
  /// In id, this message translates to:
  /// **'Sedang tidur sejak {time}'**
  String sleepAsleepSince(String time);

  /// No description provided for @sleepForgotWake.
  ///
  /// In id, this message translates to:
  /// **'Sudah lebih dari 14 jam. Lupa catat bangun? Pilih Bangun, lalu isi jamnya.'**
  String get sleepForgotWake;

  /// No description provided for @sleepStarted.
  ///
  /// In id, this message translates to:
  /// **'Tidur dimulai {time}'**
  String sleepStarted(String time);

  /// No description provided for @sleepWoke.
  ///
  /// In id, this message translates to:
  /// **'Bangun tercatat {time}'**
  String sleepWoke(String time);

  /// No description provided for @sleepUpdated.
  ///
  /// In id, this message translates to:
  /// **'Tidur diperbarui'**
  String get sleepUpdated;

  /// No description provided for @sleepLoadError.
  ///
  /// In id, this message translates to:
  /// **'Catatan tidur tidak bisa dimuat.'**
  String get sleepLoadError;

  /// No description provided for @sleepDeleted.
  ///
  /// In id, this message translates to:
  /// **'Tidur dihapus'**
  String get sleepDeleted;

  /// No description provided for @sleepLastSleep.
  ///
  /// In id, this message translates to:
  /// **'Terakhir tidur'**
  String get sleepLastSleep;

  /// No description provided for @sleepLastWake.
  ///
  /// In id, this message translates to:
  /// **'Terakhir bangun'**
  String get sleepLastWake;

  /// No description provided for @sleepOngoingFor.
  ///
  /// In id, this message translates to:
  /// **'Sedang tidur - {duration}'**
  String sleepOngoingFor(String duration);

  /// No description provided for @sleepOngoingExtra.
  ///
  /// In id, this message translates to:
  /// **'+{duration} sedang berjalan'**
  String sleepOngoingExtra(String duration);

  /// No description provided for @sleepDurationUntilMidnight.
  ///
  /// In id, this message translates to:
  /// **'Durasi tidur s/d 00:00: {duration}'**
  String sleepDurationUntilMidnight(String duration);

  /// No description provided for @sleepDurationSinceMidnight.
  ///
  /// In id, this message translates to:
  /// **'Durasi tidur sejak 00:00: {duration}'**
  String sleepDurationSinceMidnight(String duration);

  /// No description provided for @sleepSummaryTitle.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan tidur'**
  String get sleepSummaryTitle;

  /// No description provided for @sleepSummaryTotal.
  ///
  /// In id, this message translates to:
  /// **'Total tidur'**
  String get sleepSummaryTotal;

  /// No description provided for @sleepSummaryAwake.
  ///
  /// In id, this message translates to:
  /// **'Total bangun'**
  String get sleepSummaryAwake;

  /// No description provided for @sleepSummaryLongest.
  ///
  /// In id, this message translates to:
  /// **'Tidur terlama'**
  String get sleepSummaryLongest;

  /// No description provided for @sleepSummaryAverage.
  ///
  /// In id, this message translates to:
  /// **'Rata-rata per sesi'**
  String get sleepSummaryAverage;

  /// No description provided for @sleepCountToday.
  ///
  /// In id, this message translates to:
  /// **'sesi hari ini'**
  String get sleepCountToday;

  /// No description provided for @sleepCountOnDay.
  ///
  /// In id, this message translates to:
  /// **'sesi {date}'**
  String sleepCountOnDay(String date);

  /// No description provided for @sleepCountLastDays.
  ///
  /// In id, this message translates to:
  /// **'sesi dalam {count} hari terakhir'**
  String sleepCountLastDays(int count);

  /// No description provided for @sleepCountSpan.
  ///
  /// In id, this message translates to:
  /// **'sesi {from} – {to}'**
  String sleepCountSpan(String from, String to);

  /// No description provided for @sleepChartTitle.
  ///
  /// In id, this message translates to:
  /// **'Tidur harian'**
  String get sleepChartTitle;

  /// No description provided for @sleepChartHint.
  ///
  /// In id, this message translates to:
  /// **'Setiap titik adalah satu hari. Titik lebih tinggi berarti tidur lebih lama hari itu.'**
  String get sleepChartHint;

  /// No description provided for @sleepChartPoint.
  ///
  /// In id, this message translates to:
  /// **'{duration} pada {date}'**
  String sleepChartPoint(String duration, String date);

  /// No description provided for @homeGreetingMorning.
  ///
  /// In id, this message translates to:
  /// **'Selamat pagi'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In id, this message translates to:
  /// **'Selamat siang'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In id, this message translates to:
  /// **'Selamat sore'**
  String get homeGreetingEvening;

  /// No description provided for @homeGreetingNight.
  ///
  /// In id, this message translates to:
  /// **'Selamat malam'**
  String get homeGreetingNight;

  /// No description provided for @homeActivityTitle.
  ///
  /// In id, this message translates to:
  /// **'Aktivitas hari ini'**
  String get homeActivityTitle;

  /// No description provided for @homeActivityHint.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan singkat catatan hari ini.'**
  String get homeActivityHint;

  /// No description provided for @homeActivityCount.
  ///
  /// In id, this message translates to:
  /// **'{count} aktivitas'**
  String homeActivityCount(int count);

  /// No description provided for @homeFeedCount.
  ///
  /// In id, this message translates to:
  /// **'{count} minum'**
  String homeFeedCount(int count);

  /// No description provided for @homePumpCount.
  ///
  /// In id, this message translates to:
  /// **'{count} pompa'**
  String homePumpCount(int count);

  /// No description provided for @homeMlTotal.
  ///
  /// In id, this message translates to:
  /// **'total {ml} ml'**
  String homeMlTotal(String ml);

  /// No description provided for @sleepAsleepNow.
  ///
  /// In id, this message translates to:
  /// **'Sedang tidur'**
  String get sleepAsleepNow;

  /// No description provided for @sleepForDuration.
  ///
  /// In id, this message translates to:
  /// **'selama {duration}'**
  String sleepForDuration(String duration);

  /// No description provided for @homeTimelineTitle.
  ///
  /// In id, this message translates to:
  /// **'Hari ini'**
  String get homeTimelineTitle;

  /// No description provided for @homeTimelineEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada catatan hari ini.'**
  String get homeTimelineEmpty;

  /// No description provided for @homeFilterAll.
  ///
  /// In id, this message translates to:
  /// **'Semua'**
  String get homeFilterAll;

  /// No description provided for @homeFilterLabel.
  ///
  /// In id, this message translates to:
  /// **'Tampilkan jenis catatan'**
  String get homeFilterLabel;

  /// No description provided for @homeFilterEmptyFeed.
  ///
  /// In id, this message translates to:
  /// **'Belum ada susu pada tanggal ini.'**
  String get homeFilterEmptyFeed;

  /// No description provided for @homeFilterEmptyPump.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pompa pada tanggal ini.'**
  String get homeFilterEmptyPump;

  /// No description provided for @homeFilterEmptySleep.
  ///
  /// In id, this message translates to:
  /// **'Belum ada tidur pada tanggal ini.'**
  String get homeFilterEmptySleep;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
