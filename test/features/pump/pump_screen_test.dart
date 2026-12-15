import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/core/share/whatsapp.dart';
import 'package:nurtory/core/widgets/daily_chart.dart';
import 'package:nurtory/core/widgets/day_strip.dart';
import 'package:nurtory/core/widgets/log_cards.dart';
import 'package:nurtory/core/widgets/period_picker.dart';
import 'package:nurtory/core/widgets/stat_tile.dart';
import 'package:nurtory/features/pump/presentation/pump_form.dart';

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

  Map<String, Map<String, Object?>> pumps() => server.rowsOf('pump_logs');

  /// A session saved in the web app.
  void pump(String date, String time, int amountMl) {
    final id = '$date $time';
    pumps()[id] = {
      'id': id,
      'user_id': 'user-1',
      'logged_date': date,
      'logged_time': '$time:00',
      'amount_ml': amountMl,
    };
  }

  Future<void> openPumps(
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
    await tester.tap(find.byType(NavigationDestination).at(3));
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

  Finder stat(String value, String label) => find.byWidgetPredicate(
    (widget) =>
        widget is StatTile && widget.value == value && widget.label == label,
    description: '"$value" for "$label"',
  );

  Finder inLastCard(String text) =>
      find.descendant(of: find.byType(LastLogCard), matching: find.text(text));

  testWidgets('says so when there are none', (tester) async {
    await openPumps(tester);

    expect(find.text('Belum ada catatan pompa.'), findsOneWidget);
  });

  testWidgets('shows the last session and sums up today', (tester) async {
    pump('2026-12-14', '06:00', 120);
    pump('2026-12-14', '09:00', 0);
    pump('2026-12-14', '13:30', 91);
    pump('2026-12-13', '22:00', 500);

    await openPumps(tester);

    expect(inLastCard('3j lalu'), findsOneWidget);
    expect(inLastCard('13:30 · 91 ml'), findsOneWidget);
    expect(find.text('3 catatan'), findsOneWidget);
    // Yesterday's 500 ml is not part of it, and 0 ml counts in the average.
    expect(stat('3', 'sesi hari ini'), findsOneWidget);
    expect(stat('211 ml', 'Total'), findsOneWidget);
    expect(stat('70 ml', 'Rata-rata'), findsOneWidget);
    expect(find.text('Jarak antar pompa'), findsOneWidget);
    expect(stat('3j 45m', 'Rata-rata'), findsOneWidget);
    expect(stat('3j', 'Terpendek'), findsOneWidget);
    expect(stat('4j 30m', 'Terpanjang'), findsOneWidget);
    expect(findLog('Pompa', '0 ml'), findsOneWidget);
    expect(find.byType(DailyChart), findsNothing);
  });

  testWidgets('another day changes the summary and the history', (
    tester,
  ) async {
    pump('2026-12-14', '06:00', 120);
    pump('2026-12-12', '20:00', 150);
    await openPumps(tester);

    await tap(
      tester,
      find.descendant(of: find.byType(DayStrip), matching: find.text('12')),
    );

    expect(find.text('Sabtu, 12 Desember 2026'), findsOneWidget);
    expect(stat('1', 'sesi 12 Des 2026'), findsOneWidget);
    expect(findLog('Pompa', '150 ml'), findsOneWidget);
    expect(findLog('Pompa', '120 ml'), findsNothing);
    expect(inLastCard('06:00 · 120 ml'), findsOneWidget);
    expect(find.text('Jarak antar pompa'), findsNothing);
  });

  testWidgets('7 days count every session and draw a chart', (tester) async {
    pump('2026-12-14', '06:00', 120);
    pump('2026-12-14', '09:00', 60);
    pump('2026-12-10', '20:00', 150);
    pump('2026-12-07', '20:00', 999);
    await openPumps(tester);

    await tap(tester, find.byType(PeriodPicker));
    await tap(
      tester,
      find.ancestor(
        of: find.text('7 hari'),
        matching: find.byWidgetPredicate(
          (widget) => widget is CheckedPopupMenuItem,
        ),
      ),
    );

    expect(stat('3', 'sesi dalam 7 hari terakhir'), findsOneWidget);
    expect(stat('330 ml', 'Total'), findsOneWidget);
    expect(stat('110 ml', 'Rata-rata'), findsOneWidget);
    expect(find.text('Pompa harian'), findsOneWidget);
    final chart = tester.widget<DailyChart>(find.byType(DailyChart));
    expect([for (final day in chart.days) day.value], [0, 0, 1, 0, 0, 0, 2]);
  });

  testWidgets('tapping a session opens it to change', (tester) async {
    pump('2026-12-14', '06:00', 120);
    await openPumps(tester);

    await tap(tester, findLog('Pompa', '120 ml'));
    expect(find.text('Ubah pompa'), findsOneWidget);
    expect(find.text('120'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '0');
    await tap(tester, find.text('Simpan perubahan'));

    expect(find.byType(PumpForm), findsNothing);
    expect(find.text('Pompa diperbarui'), findsOneWidget);
    expect(findLog('Pompa', '0 ml'), findsOneWidget);
    // The same row changed on the server, no new one was added.
    expect(pumps().keys, ['2026-12-14 06:00']);
    expect(pumps()['2026-12-14 06:00']!['amount_ml'], 0);
  });

  testWidgets('a new session shows up in the list', (tester) async {
    pump('2026-12-14', '06:00', 120);
    await openPumps(tester);

    await tap(tester, find.byType(FloatingActionButton));
    await tap(tester, find.text('90 ml').hitTestable());
    await tap(tester, find.widgetWithText(FilledButton, 'Catat pompa'));

    expect(findLog('Pompa', '90 ml'), findsOneWidget);
    expect(inLastCard('16:30 · 90 ml'), findsOneWidget);
    expect(pumps(), hasLength(2));
  });

  testWidgets('deleting asks first', (tester) async {
    pump('2026-12-14', '06:00', 120);
    await openPumps(tester);

    await choose(tester, 'Hapus');
    await tap(tester, find.widgetWithText(TextButton, 'Hapus'));

    expect(find.text('Pompa dihapus'), findsOneWidget);
    expect(find.text('Belum ada catatan pompa.'), findsOneWidget);
    expect(pumps(), isEmpty);
  });

  testWidgets('a session is shared like in the web app', (tester) async {
    pump('2026-12-14', '06:00', 120);
    await openPumps(tester);

    await choose(tester, 'Kirim ke WhatsApp');

    expect(shared, ['Pompa · 06:00\n120 ml']);
  });

  testWidgets('reads well in English', (tester) async {
    pump('2026-12-14', '06:00', 120);
    pump('2026-12-14', '09:00', 60);
    await openPumps(tester, phoneLocale: const Locale('en'));

    expect(stat('2', 'sessions today'), findsOneWidget);
    expect(find.text('Pumping summary'), findsOneWidget);
    expect(find.text('Time between pumps'), findsOneWidget);
    expect(findLog('Pump', '60 ml'), findsOneWidget);
  });
}
