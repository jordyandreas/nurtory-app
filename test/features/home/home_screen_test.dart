import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/features/feed/presentation/feed_form.dart';
import 'package:nurtory/features/pump/presentation/pump_form.dart';
import 'package:nurtory/features/pump/presentation/pump_screen.dart';
import 'package:nurtory/features/sleep/presentation/sleep_form.dart';
import 'package:nurtory/features/sleep/presentation/sleep_screen.dart';

import '../../helpers/fake_sync_server.dart';
import '../../helpers/pump_app.dart';

void main() {
  late FakeSyncServer server;

  setUp(() {
    resetPreferences();
    server = FakeSyncServer();
  });

  /// A log saved in the web app.
  void row(String table, String date, String time, Map<String, Object?> rest) {
    final id = '$table $date $time';
    server.rowsOf(table)[id] = {
      'id': id,
      'user_id': 'user-1',
      'logged_date': date,
      'logged_time': '$time:00',
      ...rest,
    };
  }

  void feed(String date, String time, int ml) =>
      row('feed_logs', date, time, {'kind': 'formula', 'amount_ml': ml});
  void pump(String date, String time, int ml) =>
      row('pump_logs', date, time, {'amount_ml': ml});
  void sleep(String date, String time, String kind) =>
      row('sleep_logs', date, time, {'kind': kind});

  Future<void> openHome(
    WidgetTester tester, {
    DateTime? now,
    Locale phoneLocale = const Locale('id'),
  }) async {
    useTallPhone(tester);
    await pumpApp(
      tester,
      phoneLocale: phoneLocale,
      server: server,
      clock: () => now ?? DateTime(2026, 12, 14, 16, 30),
    );
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    final target = find.text(text);
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  testWidgets('greets by the hour with the time and the date', (tester) async {
    await openHome(tester, now: DateTime(2026, 12, 14, 7, 5));

    expect(find.text('Selamat pagi ☀️'), findsOneWidget);
    expect(find.textContaining('07:05'), findsOneWidget);
    expect(find.textContaining('Senin, 14 Desember 2026'), findsOneWidget);
  });

  testWidgets('an empty day shows zeros, not an error', (tester) async {
    await openHome(tester);

    expect(find.text('Aktivitas hari ini'), findsOneWidget);
    expect(find.text('0 aktivitas'), findsOneWidget);
    expect(find.text('0 minum'), findsOneWidget);
    expect(find.text('0 pompa'), findsOneWidget);
    expect(find.text('total 0 ml'), findsNWidgets(2));
    expect(find.text('0m'), findsOneWidget);
  });

  testWidgets("sums up today's logs with the last of each", (tester) async {
    feed('2026-12-14', '08:00', 90);
    feed('2026-12-14', '14:30', 120);
    feed('2026-12-13', '22:00', 500);
    pump('2026-12-14', '10:00', 150);
    sleep('2026-12-13', '20:45', 'sleep');
    sleep('2026-12-14', '06:15', 'wake');
    sleep('2026-12-14', '15:30', 'sleep');
    await openHome(tester);

    // 2 feeds, 1 pump, and 2 sleep moments today.
    expect(find.text('5 aktivitas'), findsOneWidget);
    expect(find.text('2 minum'), findsOneWidget);
    expect(find.text('total 210 ml'), findsOneWidget);
    expect(find.text('14:30'), findsOneWidget);
    expect(find.text('2j lalu'), findsOneWidget);
    expect(find.text('Sufor · 120 ml'), findsOneWidget);

    expect(find.text('1 pompa'), findsOneWidget);
    expect(find.text('total 150 ml'), findsOneWidget);
    expect(find.text('150 ml'), findsOneWidget);

    expect(find.text('6j 15m'), findsOneWidget);
    expect(find.text('+1j sedang berjalan'), findsOneWidget);
    expect(find.text('Sedang tidur'), findsOneWidget);
    expect(find.text('15:30'), findsOneWidget);
    expect(find.text('selama 1j'), findsOneWidget);
  });

  testWidgets('a last log from yesterday says so', (tester) async {
    pump('2026-12-13', '22:00', 90);
    await openHome(tester);

    expect(find.text('0 pompa'), findsOneWidget);
    expect(find.text('Kemarin 22:00'), findsOneWidget);
  });

  testWidgets('a kind opens its tab', (tester) async {
    await openHome(tester);

    await tapText(tester, '0 pompa');
    expect(find.byType(PumpScreen), findsOneWidget);

    await tester.tap(find.byType(NavigationDestination).first);
    await tester.pumpAndSettle();
    await tapText(tester, '0m');
    expect(find.byType(SleepScreen), findsOneWidget);
  });

  Future<void> tapButton(WidgetTester tester, String label) async {
    final target = find.widgetWithText(FilledButton, label).hitTestable();
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  testWidgets('a feed logged from Home shows up in its totals', (tester) async {
    await openHome(tester);

    await tapButton(tester, 'Catat susu');
    expect(find.byType(FeedForm), findsOneWidget);
    await tester.tap(find.text('90 ml').hitTestable());
    await tester.pumpAndSettle();
    await tapButton(tester, 'Catat susu');

    expect(find.byType(FeedForm), findsNothing);
    expect(find.text('Susu tercatat'), findsOneWidget);
    expect(find.text('1 minum'), findsOneWidget);
    expect(find.text('total 90 ml'), findsOneWidget);
    expect(server.rowsOf('feed_logs'), hasLength(1));
  });

  testWidgets('a pump logged from Home shows up in its totals', (tester) async {
    await openHome(tester);

    await tapButton(tester, 'Catat pompa');
    expect(find.byType(PumpForm), findsOneWidget);
    await tester.tap(find.text('120 ml').hitTestable());
    await tester.pumpAndSettle();
    await tapButton(tester, 'Catat pompa');

    expect(find.text('1 pompa'), findsOneWidget);
    expect(find.text('total 120 ml'), findsOneWidget);
  });

  testWidgets('the sleep button logs the wake while the baby sleeps', (
    tester,
  ) async {
    sleep('2026-12-14', '15:30', 'sleep');
    await openHome(tester);

    await tapButton(tester, 'Catat tidur');
    expect(find.byType(SleepForm), findsOneWidget);
    await tapButton(tester, 'Catat bangun');

    expect(find.text('Sedang tidur'), findsNothing);
    expect(find.text('1j'), findsOneWidget);
    expect(server.rowsOf('sleep_logs').values.last['kind'], 'wake');
  });

  testWidgets('reads well in English', (tester) async {
    feed('2026-12-14', '08:00', 90);
    await openHome(
      tester,
      phoneLocale: const Locale('en'),
      now: DateTime(2026, 12, 14, 22),
    );

    expect(find.text('Good Night ✨'), findsOneWidget);
    expect(find.text("Today's activity"), findsOneWidget);
    expect(find.text('1 activity'), findsOneWidget);
    expect(find.text('1 feed'), findsOneWidget);
    expect(find.text('0 pumps'), findsOneWidget);
    expect(find.text('90 ml total'), findsOneWidget);
  });

  testWidgets('meets the touch target and label guidelines', (tester) async {
    final semantics = tester.ensureSemantics();
    feed('2026-12-14', '08:00', 90);
    await openHome(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    semantics.dispose();
  });

  for (final language in ['id', 'en']) {
    testWidgets('fits a small phone with 200% text in $language', (
      tester,
    ) async {
      feed('2026-12-14', '08:00', 90);
      sleep('2026-12-14', '15:30', 'sleep');
      tester.view
        ..physicalSize = const Size(320, 568)
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpApp(
        tester,
        phoneLocale: Locale(language),
        server: server,
        clock: () => DateTime(2026, 12, 14, 16, 30),
      );
      await tester.drag(find.byType(ListView), const Offset(0, -2000));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      // Half a phone is too narrow for the labels, so each gets a row.
      final button = find.byType(FilledButton).last;
      expect(tester.getSize(button).width, 320 - 2 * 16);
    });
  }
}
