import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/features/diaper/presentation/diaper_screen.dart';
import 'package:nurtory/features/feed/presentation/feed_screen.dart';
import 'package:nurtory/features/home/presentation/home_screen.dart';
import 'package:nurtory/features/pump/presentation/pump_screen.dart';
import 'package:nurtory/features/sleep/presentation/sleep_screen.dart';

import '../../helpers/pump_app.dart';

void main() {
  setUp(resetPreferences);

  Finder tab(String label) => find.descendant(
    of: find.byType(NavigationBar),
    matching: find.text(label),
  );

  Future<void> open(WidgetTester tester, String label) async {
    await tester.tap(tab(label));
    await tester.pumpAndSettle();
  }

  testWidgets('each tab opens its own screen', (tester) async {
    await pumpApp(tester);
    expect(find.byType(HomeScreen), findsOneWidget);

    for (final (label, screen) in const [
      ('Susu', FeedScreen),
      ('Popok', DiaperScreen),
      ('Pompa', PumpScreen),
      ('Tidur', SleepScreen),
      ('Beranda', HomeScreen),
    ]) {
      await open(tester, label);
      expect(find.byType(screen), findsOneWidget, reason: label);
    }
  });

  testWidgets('a hidden tab stops its animations', (tester) async {
    await pumpApp(tester);
    await open(tester, 'Susu');

    bool isTicking(Type screen) => TickerMode.valuesOf(
      tester.element(find.byType(screen, skipOffstage: false)),
    ).enabled;
    expect(isTicking(FeedScreen), isTrue);
    expect(isTicking(HomeScreen), isFalse);
  });

  testWidgets('a tab stays alive while another one is open', (tester) async {
    await pumpApp(tester);
    await open(tester, 'Susu');
    final before = tester.element(find.byType(FeedScreen));

    await open(tester, 'Tidur');
    await open(tester, 'Susu');

    expect(tester.element(find.byType(FeedScreen)), same(before));
  });

  testWidgets('back goes to the first tab, then leaves the app', (
    tester,
  ) async {
    await pumpApp(tester);
    await open(tester, 'Pompa');

    expect(await tester.binding.handlePopRoute(), isTrue);
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);

    expect(await tester.binding.handlePopRoute(), isFalse);
  });

  testWidgets('changing the language keeps the open tab', (tester) async {
    await pumpApp(tester);
    await open(tester, 'Tidur');

    tester.platformDispatcher.localesTestValue = [const Locale('en')];
    await tester.pumpAndSettle();

    expect(find.byType(SleepScreen), findsOneWidget);
    expect(tab('Sleep'), findsOneWidget);
  });

  testWidgets('an open sheet covers the bottom bar', (tester) async {
    for (final tooltip in ['Bahasa', 'Akun']) {
      await pumpApp(tester);
      await tester.tap(find.byTooltip(tooltip));
      await tester.pumpAndSettle();

      expect(tab('Susu').hitTestable(), findsNothing, reason: tooltip);
    }
  });

  testWidgets('every tab fits a small phone at 200% text size', (tester) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await pumpApp(tester);
    for (final label in ['Susu', 'Popok', 'Pompa', 'Tidur']) {
      await open(tester, label);
      expect(tester.takeException(), isNull, reason: label);
    }
  });
}
