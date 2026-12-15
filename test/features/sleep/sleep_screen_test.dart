import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/core/share/whatsapp.dart';
import 'package:nurtory/core/widgets/daily_chart.dart';
import 'package:nurtory/core/widgets/day_strip.dart';
import 'package:nurtory/core/widgets/log_cards.dart';
import 'package:nurtory/core/widgets/period_picker.dart';
import 'package:nurtory/core/widgets/stat_tile.dart';
import 'package:nurtory/features/sleep/presentation/sleep_form.dart';

import '../../helpers/fake_sync_server.dart';
import '../../helpers/find_log.dart';
import '../../helpers/pump_app.dart';

void main() {
  late FakeSyncServer server;
  late List<String> shared;

  setUp(() {
    resetPreferences();
    server = FakeSyncServer();
    shared = [];
  });

  Map<String, Map<String, Object?>> sleeps() => server.rowsOf('sleep_logs');

  /// A moment saved in the web app.
  void moment(String date, String time, String kind) {
    final id = '$date $time';
    sleeps()[id] = {
      'id': id,
      'user_id': 'user-1',
      'logged_date': date,
      'logged_time': '$time:00',
      'kind': kind,
    };
  }

  /// A night across midnight, a nap, and a sleep that is still running.
  void busyDay() {
    moment('2026-12-13', '20:45', 'sleep');
    moment('2026-12-14', '06:15', 'wake');
    moment('2026-12-14', '13:00', 'sleep');
    moment('2026-12-14', '14:30', 'wake');
    moment('2026-12-14', '15:30', 'sleep');
  }

  Future<void> openSleep(
    WidgetTester tester, {
    Locale phoneLocale = const Locale('id'),
  }) async {
    useTallPhone(tester);
    await pumpApp(
      tester,
      phoneLocale: phoneLocale,
      server: server,
      clock: () => DateTime(2026, 12, 14, 16, 30),
      overrides: [
        shareOnWhatsAppProvider.overrideWithValue((text) async {
          shared.add(text);
          return true;
        }),
      ],
    );
    await tester.tap(find.byType(NavigationDestination).at(4));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  Future<void> choose(WidgetTester tester, String action) async {
    await tap(tester, find.byTooltip('Pilihan').first);
    await tap(tester, find.text(action));
  }

  Future<void> pickPeriod(WidgetTester tester, String label) async {
    await tap(tester, find.byType(PeriodPicker));
    await tap(
      tester,
      find.ancestor(
        of: find.text(label),
        matching: find.byWidgetPredicate(
          (widget) => widget is CheckedPopupMenuItem,
        ),
      ),
    );
  }

  Finder stat(String value, String label, {String? note}) =>
      find.byWidgetPredicate(
        (widget) =>
            widget is StatTile &&
            widget.value == value &&
            widget.label == label &&
            widget.note == note,
        description: '"$value" for "$label" with note "$note"',
      );

  Finder lastCard(String label, String details) => find.byWidgetPredicate(
    (widget) =>
        widget is LastLogCard &&
        widget.label == label &&
        widget.details == details,
    description: 'last card "$label" with "$details"',
  );

  Finder counted(String text) => find.text(text, findRichText: true);

  testWidgets('says so when there are none', (tester) async {
    await openSleep(tester);

    expect(find.text('Belum ada catatan tidur.'), findsOneWidget);
  });

  testWidgets('shows the last sleep and wake, and sums up today', (
    tester,
  ) async {
    busyDay();
    await openSleep(tester);

    expect(lastCard('Terakhir tidur', 'Sedang tidur - 1j'), findsOneWidget);
    expect(lastCard('Terakhir bangun', 'Durasi tidur: 1j 30m'), findsOneWidget);
    expect(find.text('4 catatan'), findsOneWidget);
    // The night counts from midnight; the running sleep is only a note.
    expect(counted('2 sesi hari ini'), findsOneWidget);
    expect(
      stat('7j 45m', 'Total tidur', note: '+1j sedang berjalan'),
      findsOneWidget,
    );
    expect(stat('7j 45m', 'Total bangun'), findsOneWidget);
    expect(stat('6j 15m', 'Tidur terlama'), findsOneWidget);
    expect(stat('3j 53m', 'Rata-rata per sesi'), findsOneWidget);
    expect(find.byType(DailyChart), findsNothing);
  });

  testWidgets('history rows only count their own day', (tester) async {
    busyDay();
    await openSleep(tester);

    expect(
      findLog('Bangun', 'Durasi tidur sejak 00:00: 6j 15m'),
      findsOneWidget,
    );
    expect(findLog('Bangun', 'Durasi tidur: 1j 30m'), findsOneWidget);
    expect(findLog('Tidur', ''), findsNWidgets(2));

    await tap(
      tester,
      find.descendant(of: find.byType(DayStrip), matching: find.text('13')),
    );
    expect(findLog('Tidur', 'Durasi tidur s/d 00:00: 3j 15m'), findsOneWidget);
    expect(counted('0 sesi 13 Des 2026'), findsNothing);
    expect(counted('1 sesi 13 Des 2026'), findsOneWidget);
    expect(stat('3j 15m', 'Total tidur'), findsOneWidget);
  });

  testWidgets('a wake at midnight has nothing to add that day', (tester) async {
    moment('2026-12-13', '22:00', 'sleep');
    moment('2026-12-14', '00:00', 'wake');
    await openSleep(tester);

    expect(findLog('Bangun', ''), findsOneWidget);
    expect(lastCard('Terakhir bangun', 'Durasi tidur: 2j'), findsOneWidget);
    expect(lastCard('Terakhir tidur', ''), findsOneWidget);
  });

  testWidgets('a sleep past 14 hours stops counting as running', (
    tester,
  ) async {
    moment('2026-12-14', '02:00', 'sleep');
    await openSleep(tester);

    expect(
      lastCard('Terakhir tidur', 'Sedang tidur - 14j 30m'),
      findsOneWidget,
    );
    expect(find.byType(LastLogCard), findsOneWidget);
    expect(stat('0m', 'Total tidur'), findsOneWidget);
  });

  testWidgets('7 days chart the minutes of sleep per day', (tester) async {
    busyDay();
    moment('2026-12-07', '13:00', 'sleep');
    moment('2026-12-07', '15:00', 'wake');
    // Awake for an hour on another day of the period.
    moment('2026-12-10', '08:00', 'wake');
    moment('2026-12-10', '09:00', 'sleep');
    await openSleep(tester);

    await pickPeriod(tester, '7 hari');

    expect(counted('2 sesi dalam 7 hari terakhir'), findsOneWidget);
    expect(stat('11j', 'Total tidur', note: '+1j sedang berjalan'), findsOne);
    expect(stat('9j 30m', 'Tidur terlama'), findsOneWidget);
    expect(stat('8j 45m', 'Total bangun'), findsOneWidget);
    expect(find.text('Tidur harian'), findsOneWidget);
    final chart = tester.widget<DailyChart>(find.byType(DailyChart));
    expect(
      [for (final day in chart.days) day.value],
      [0, 0, 0, 0, 0, 195, 465],
    );
    expect(chart.valueLabel!(465), '7j 45m');
    expect(chart.pointLabel(465, 'Min, 14 Des'), '7j 45m pada Min, 14 Des');
  });

  testWidgets('tapping a moment opens it to change', (tester) async {
    busyDay();
    await openSleep(tester);

    await tap(tester, findLog('Bangun', 'Durasi tidur: 1j 30m'));
    expect(find.text('Ubah tidur'), findsOneWidget);
    await tap(tester, find.text('Tidur').hitTestable());
    await tap(tester, find.text('Simpan perubahan'));

    expect(find.byType(SleepForm), findsNothing);
    expect(find.text('Tidur diperbarui'), findsOneWidget);
    expect(sleeps()['2026-12-14 14:30']!['kind'], 'sleep');
    expect(sleeps(), hasLength(5));
  });

  testWidgets('a wake from the + button ends the running sleep', (
    tester,
  ) async {
    busyDay();
    await openSleep(tester);

    await tap(tester, find.byType(FloatingActionButton));
    await tap(tester, find.widgetWithText(FilledButton, 'Catat bangun'));

    expect(lastCard('Terakhir bangun', 'Durasi tidur: 1j'), findsOneWidget);
    expect(lastCard('Terakhir tidur', ''), findsOneWidget);
    expect(stat('8j 45m', 'Total tidur'), findsOneWidget);
    // No dot is left behind without details.
    expect(
      find.descendant(
        of: lastCard('Terakhir tidur', ''),
        matching: find.text('15:30'),
      ),
      findsOneWidget,
    );
    expect(sleeps(), hasLength(6));
  });

  testWidgets('deleting asks first', (tester) async {
    moment('2026-12-14', '13:00', 'sleep');
    await openSleep(tester);

    await choose(tester, 'Hapus');
    await tap(tester, find.widgetWithText(TextButton, 'Hapus'));

    expect(find.text('Tidur dihapus'), findsOneWidget);
    expect(find.text('Belum ada catatan tidur.'), findsOneWidget);
    expect(sleeps(), isEmpty);
  });

  testWidgets('a wake is shared with its sleep, like the web', (tester) async {
    moment('2026-12-14', '13:00', 'sleep');
    moment('2026-12-14', '14:30', 'wake');
    await openSleep(tester);

    await choose(tester, 'Kirim ke WhatsApp');

    expect(shared, ['Bangun · 14:30\nDurasi tidur: 1j 30m']);
  });

  testWidgets('reads well in English', (tester) async {
    busyDay();
    await openSleep(tester, phoneLocale: const Locale('en'));

    expect(find.text('Sleep summary'), findsOneWidget);
    expect(lastCard('Last asleep', 'Asleep now - 1h'), findsOneWidget);
    expect(counted('2 sessions today'), findsOneWidget);
    expect(findLog('Woke up', 'Slept 6h 15m since 00:00'), findsOneWidget);
  });

  testWidgets('meets the touch target and label guidelines', (tester) async {
    final semantics = tester.ensureSemantics();
    busyDay();
    await openSleep(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    semantics.dispose();
  });

  testWidgets('fits a small phone with 200% text', (tester) async {
    busyDay();
    await openSleep(tester);
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
