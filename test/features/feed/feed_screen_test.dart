import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/core/widgets/daily_chart.dart';
import 'package:nurtory/core/widgets/day_strip.dart';
import 'package:nurtory/core/widgets/log_cards.dart';
import 'package:nurtory/core/widgets/period_picker.dart';
import 'package:nurtory/core/widgets/stat_tile.dart';

import '../../helpers/fake_sync_server.dart';
import '../../helpers/find_log.dart';
import '../../helpers/pump_app.dart';

void main() {
  late FakeSyncServer server;
  late DateTime now;

  setUp(() {
    resetPreferences();
    server = FakeSyncServer();
    now = DateTime(2026, 12, 14, 16, 30);
  });

  void bottle(String date, String time, int amountMl) {
    final id = '$date $time';
    server.rows[id] = {
      'id': id,
      'user_id': 'user-1',
      'logged_date': date,
      'logged_time': '$time:00',
      'kind': 'formula',
      'side': null,
      'duration_min': null,
      'amount_ml': amountMl,
    };
  }

  Future<void> openFeeds(
    WidgetTester tester, {
    bool isSmallPhone = false,
    Locale phoneLocale = const Locale('id'),
  }) async {
    if (!isSmallPhone) useTallPhone(tester);
    await pumpApp(
      tester,
      phoneLocale: phoneLocale,
      server: server,
      clock: () => now,
    );
    await tester.tap(find.byType(NavigationDestination).at(1));
    await tester.pumpAndSettle();
  }

  Future<void> tapDay(WidgetTester tester, int day) async {
    await tester.tap(
      find.descendant(of: find.byType(DayStrip), matching: find.text('$day')),
    );
    await tester.pumpAndSettle();
  }

  Finder stat(String value, String label) => find.byWidgetPredicate(
    (widget) =>
        widget is StatTile && widget.value == value && widget.label == label,
    description: '"$value" for "$label"',
  );

  Finder inLastCard(String text) =>
      find.descendant(of: find.byType(LastLogCard), matching: find.text(text));

  testWidgets('shows the last feed and sums up today', (tester) async {
    bottle('2026-12-14', '08:00', 60);
    bottle('2026-12-14', '11:00', 90);
    bottle('2026-12-14', '15:30', 90);
    bottle('2026-12-13', '20:00', 500);

    await openFeeds(tester);

    expect(inLastCard('1j lalu'), findsOneWidget);
    expect(inLastCard('15:30 · Sufor · 90 ml'), findsOneWidget);
    expect(find.text('Senin, 14 Desember 2026'), findsOneWidget);
    expect(find.text('3 catatan'), findsOneWidget);
    // Yesterday's 500 ml is not part of it.
    expect(stat('3', 'minum hari ini'), findsOneWidget);
    expect(stat('240 ml', 'Total botol'), findsOneWidget);
    expect(stat('80 ml', 'Rata-rata botol'), findsOneWidget);
    expect(stat('0m', 'Menyusui'), findsOneWidget);
    expect(stat('3j 45m', 'Rata-rata'), findsOneWidget);
    expect(stat('3j', 'Terpendek'), findsOneWidget);
    expect(stat('4j 30m', 'Terpanjang'), findsOneWidget);
  });

  testWidgets('another day changes the summary and the history', (
    tester,
  ) async {
    bottle('2026-12-14', '08:00', 60);
    bottle('2026-12-12', '20:00', 120);
    await openFeeds(tester);

    await tapDay(tester, 12);

    expect(find.text('Sabtu, 12 Desember 2026'), findsOneWidget);
    expect(stat('120 ml', 'Total botol'), findsOneWidget);
    expect(findLog('Sufor', '120 ml'), findsOneWidget);
    expect(findLog('Sufor', '60 ml'), findsNothing);
    // The last feed stays the last one of all days.
    expect(inLastCard('08:00 · Sufor · 60 ml'), findsOneWidget);
    // One feed has no time between.
    expect(find.text('Jarak antar minum'), findsNothing);
  });

  testWidgets('a day without feeds says so', (tester) async {
    bottle('2026-12-13', '08:00', 60);
    await openFeeds(tester);

    expect(inLastCard('Kemarin 08:00'), findsOneWidget);
    expect(find.text('0 catatan'), findsOneWidget);
    expect(find.text('Belum ada catatan pada tanggal ini.'), findsOneWidget);
    // Still there, so a longer period can be chosen.
    expect(stat('0', 'minum hari ini'), findsOneWidget);
    expect(stat('–', 'Rata-rata botol'), findsOneWidget);
    expect(find.text('Jarak antar minum'), findsNothing);
  });

  group('the summary period', () {
    Future<void> choosePeriod(WidgetTester tester, String label) async {
      await tester.tap(find.byType(PeriodPicker));
      await tester.pumpAndSettle();
      await tester.tap(
        find.ancestor(
          of: find.text(label).last,
          matching: find.byWidgetPredicate(
            (widget) => widget is CheckedPopupMenuItem,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    void logWeek() {
      bottle('2026-12-14', '08:00', 60);
      bottle('2026-12-13', '20:00', 90);
      // The first of the last 7 days.
      bottle('2026-12-08', '07:00', 120);
      // One day too early.
      bottle('2026-12-07', '23:00', 500);
    }

    testWidgets('starts with the chosen day', (tester) async {
      logWeek();
      await openFeeds(tester);

      expect(find.byTooltip('Pilih periode ringkasan'), findsOneWidget);
      expect(find.text('Hari ini'), findsOneWidget);
      expect(stat('1', 'minum hari ini'), findsOneWidget);
      expect(find.text('Total di bawah memakai periode ini.'), findsNothing);
    });

    testWidgets('the last 7 days add up every feed in them', (tester) async {
      logWeek();
      await openFeeds(tester);

      await choosePeriod(tester, '7 hari');

      expect(stat('3', 'minum dalam 7 hari terakhir'), findsOneWidget);
      expect(stat('270 ml', 'Total botol'), findsOneWidget);
      expect(stat('90 ml', 'Rata-rata botol'), findsOneWidget);
      // From 8 Dec 07:00 to 13 Dec 20:00, then to 14 Dec 08:00.
      expect(stat('133j', 'Terpanjang'), findsOneWidget);
      expect(stat('12j', 'Terpendek'), findsOneWidget);
      expect(find.text('Total di bawah memakai periode ini.'), findsOneWidget);
      // The history still shows the chosen day.
      expect(find.text('1 catatan'), findsOneWidget);
      expect(findLog('Sufor', '90 ml'), findsNothing);
    });

    testWidgets('one day has no chart', (tester) async {
      logWeek();
      await openFeeds(tester);

      expect(find.byType(DailyChart), findsNothing);
    });

    testWidgets('a longer period counts the feeds of each day', (tester) async {
      final semantics = tester.ensureSemantics();
      logWeek();
      await openFeeds(tester);

      await choosePeriod(tester, '7 hari');

      expect(find.text('Minum harian'), findsOneWidget);
      final chart = tester.widget<DailyChart>(find.byType(DailyChart));
      expect([for (final day in chart.days) day.value], [1, 0, 0, 0, 0, 1, 1]);
      expect(chart.days.first.day, DateTime(2026, 12, 8));
      expect(find.semantics.byLabel('1 minum pada Sen, 14 Des 2026'), findsOne);
      semantics.dispose();
    });

    testWidgets('the last 30 days reach further back', (tester) async {
      logWeek();
      bottle('2026-11-15', '08:00', 40);
      bottle('2026-11-14', '08:00', 40);
      await openFeeds(tester);

      await choosePeriod(tester, '30 hari');

      expect(stat('5', 'minum dalam 30 hari terakhir'), findsOneWidget);
      expect(stat('810 ml', 'Total botol'), findsOneWidget);
    });

    testWidgets('an empty day can still show a longer period', (tester) async {
      bottle('2026-12-10', '08:00', 60);
      await openFeeds(tester);

      await choosePeriod(tester, '7 hari');

      expect(stat('1', 'minum dalam 7 hari terakhir'), findsOneWidget);
      expect(find.text('Belum ada catatan pada tanggal ini.'), findsOneWidget);
    });

    testWidgets('choosing a day goes back to that day', (tester) async {
      logWeek();
      await openFeeds(tester);
      await choosePeriod(tester, '7 hari');

      await tapDay(tester, 13);

      expect(find.text('13 Des 2026'), findsOneWidget);
      expect(stat('1', 'minum 13 Des 2026'), findsOneWidget);
      expect(stat('90 ml', 'Total botol'), findsOneWidget);
    });

    testWidgets('a date range starts from the last week', (tester) async {
      logWeek();
      await openFeeds(tester);

      await choosePeriod(tester, 'Rentang tanggal');
      await tester.tap(find.text('Simpan'));
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byType(PeriodPicker),
          matching: find.text('8 Des – 14 Des 2026'),
        ),
        findsOneWidget,
      );
      expect(stat('3', 'minum 8 Des – 14 Des 2026'), findsOneWidget);
    });

    testWidgets('says the period in English', (tester) async {
      logWeek();
      await openFeeds(tester, phoneLocale: const Locale('en'));

      await choosePeriod(tester, '7 days');

      expect(stat('3', 'feeds in the last 7 days'), findsOneWidget);
      expect(find.text('The totals below use this period.'), findsOneWidget);
    });
  });

  testWidgets('only days with feeds have a dot', (tester) async {
    bottle('2026-12-14', '08:00', 60);
    bottle('2026-12-14', '09:00', 60);
    bottle('2026-12-12', '08:00', 60);

    await openFeeds(tester);

    expect(find.byKey(const ValueKey('mark')), findsNWidgets(2));
  });

  testWidgets('the calendar reaches a day far back', (tester) async {
    bottle('2026-12-14', '08:00', 60);
    bottle('2026-11-03', '20:00', 120);
    await openFeeds(tester, phoneLocale: const Locale('en'));

    await tester.tap(find.text('Monday, December 14, 2026'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Previous month'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('3').hitTestable().last);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(find.text('Tuesday, November 3, 2026'), findsOneWidget);
    expect(find.text('1 log'), findsOneWidget);
    // The row of days scrolled along.
    expect(
      find
          .descendant(of: find.byType(DayStrip), matching: find.text('3'))
          .hitTestable(),
      findsOneWidget,
    );
  });

  testWidgets('time goes on while the screen stays open', (tester) async {
    bottle('2026-12-14', '16:25', 60);
    await openFeeds(tester);
    expect(inLastCard('5m lalu'), findsOneWidget);

    now = now.add(const Duration(minutes: 1));
    await tester.pump(const Duration(minutes: 1));
    await tester.pump();

    expect(inLastCard('6m lalu'), findsOneWidget);
  });

  testWidgets('coming back to the app after midnight shows the new day', (
    tester,
  ) async {
    bottle('2026-12-14', '16:25', 60);
    await openFeeds(tester);
    // Going back to today counts as staying on today.
    await tapDay(tester, 12);
    await tapDay(tester, 14);

    now = DateTime(2026, 12, 15, 6);
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    expect(find.text('Selasa, 15 Desember 2026'), findsOneWidget);
    expect(inLastCard('Kemarin 16:25'), findsOneWidget);
  });

  testWidgets('a feed ahead of today can still be opened', (tester) async {
    bottle('2026-12-15', '01:00', 60);
    await openFeeds(tester);

    expect(find.text('Senin, 14 Desember 2026'), findsOneWidget);
    await tapDay(tester, 15);

    expect(findLog('Sufor', '60 ml'), findsOneWidget);
  });

  testWidgets('meets the touch target, label and contrast guidelines', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    bottle('2026-12-14', '08:00', 60);
    bottle('2026-12-14', '11:00', 60);
    await openFeeds(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    expect(
      tester.getSemantics(find.bySemanticsLabel('Minggu, 13 Desember 2026')),
      isSemantics(isButton: true, isSelected: false, hasTapAction: true),
    );
    semantics.dispose();
  });

  for (final language in ['id', 'en']) {
    testWidgets('fits a small phone with 200% text in $language', (
      tester,
    ) async {
      tester.view
        ..physicalSize = const Size(320, 568)
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      bottle('2026-12-14', '08:00', 60);
      bottle('2026-12-14', '11:00', 60);

      await openFeeds(
        tester,
        isSmallPhone: true,
        phoneLocale: Locale(language),
      );

      // Side by side, long words would be broken in two.
      final tiles = find.byType(StatTile, skipOffstage: false);
      expect(
        tester.getTopLeft(tiles.at(1)).dy,
        greaterThan(tester.getTopLeft(tiles.first).dy),
      );

      // Nothing overflows on the way down, and the last feed is not hidden
      // behind the button.
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -5000));
      await tester.pumpAndSettle();
      expect(
        tester.getRect(find.byType(LogCard).last).bottom,
        lessThan(tester.getRect(find.byType(FloatingActionButton)).top),
      );
    });
  }
}
