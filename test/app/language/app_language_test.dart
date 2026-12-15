import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  setUp(resetPreferences);

  Future<void> choose(WidgetTester tester, String language) async {
    await tester.tap(find.byIcon(Icons.language));
    await tester.pumpAndSettle();
    await tester.tap(find.text(language));
    await tester.pumpAndSettle();
  }

  testWidgets('follows an Indonesian phone', (tester) async {
    await pumpApp(tester);

    expect(find.text('Aktivitas hari ini'), findsOneWidget);
  });

  testWidgets('follows an English phone', (tester) async {
    await pumpApp(tester, phoneLocale: const Locale('en', 'US'));

    expect(find.text("Today's activity"), findsOneWidget);
  });

  testWidgets('falls back to Indonesian for other languages', (tester) async {
    await pumpApp(tester, phoneLocale: const Locale('de'));

    expect(find.text('Aktivitas hari ini'), findsOneWidget);
  });

  testWidgets('a chosen language survives a restart', (tester) async {
    await pumpApp(tester);
    await choose(tester, 'English');
    expect(find.text("Today's activity"), findsOneWidget);

    await pumpApp(tester);

    expect(find.text("Today's activity"), findsOneWidget);
  });

  testWidgets('can go back to following the phone', (tester) async {
    await pumpApp(tester);
    await choose(tester, 'English');
    await choose(tester, 'Use phone language');

    expect(find.text('Aktivitas hari ini'), findsOneWidget);
  });

  testWidgets('built-in Material text is translated too', (tester) async {
    await pumpApp(tester);

    final context = tester.element(find.text('Aktivitas hari ini'));
    expect(MaterialLocalizations.of(context).cancelButtonLabel, 'Batal');
  });

  testWidgets('the language sheet fits a small phone at 200% text size', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await pumpApp(tester);
    await tester.tap(find.byIcon(Icons.language));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
