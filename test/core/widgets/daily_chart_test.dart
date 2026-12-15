import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_theme.dart';
import 'package:nurtory/core/widgets/daily_chart.dart';
import 'package:nurtory/l10n/l10n.dart';

import '../../helpers/real_font.dart';

void main() {
  setUpAll(loadRealFont);

  final today = DateTime(2026, 12, 15);

  /// [values] end today.
  List<ChartDay> daysWith(List<int> values) => [
    for (var i = 0; i < values.length; i++)
      (day: DateTime(2026, 12, 15 - values.length + 1 + i), value: values[i]),
  ];

  Future<void> pumpChart(
    WidgetTester tester,
    List<ChartDay> days, {
    double width = 338,
    String Function(int value)? valueLabel,
  }) async {
    tester.view
      ..physicalSize = Size(width, 600)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        locale: const Locale('id'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: appLocalizationsDelegates,
        home: Material(
          child: Align(
            alignment: Alignment.topCenter,
            child: DailyChart(
              days: days,
              today: today,
              title: 'Minum harian',
              hint: 'Setiap titik adalah satu hari.',
              pointLabel: (value, date) => '$value minum pada $date',
              valueLabel: valueLabel,
            ),
          ),
        ),
      ),
    );
  }

  // The first one, because the close button of the number has one too.
  Finder plot() => find
      .descendant(
        of: find.byType(DailyChart),
        matching: find.byType(CustomPaint),
      )
      .first;

  /// Taps where the point of [index] is, out of [count].
  Future<void> tapDay(WidgetTester tester, int index, int count) async {
    final rect = tester.getRect(plot());
    // The points sit between the scale on the left and a small margin.
    final start = rect.left + 30;
    final end = rect.right - 30;
    await tester.tapAt(
      Offset(start + (end - start) * index / (count - 1), rect.center.dy),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('says which dates it covers', (tester) async {
    await pumpChart(tester, daysWith([1, 2, 3, 4, 5, 6, 7]));

    expect(find.text('Minum harian'), findsOneWidget);
    expect(find.text('9 Des – 15 Des 2026'), findsOneWidget);
    expect(find.text('Setiap titik adalah satu hari.'), findsOneWidget);
  });

  testWidgets('a screen reader hears every day with its number', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpChart(tester, daysWith([0, 2, 5]));

    expect(find.semantics.byLabel('0 minum pada Min, 13 Des 2026'), findsOne);
    expect(find.semantics.byLabel('2 minum pada Sen, 14 Des 2026'), findsOne);
    expect(find.semantics.byLabel('5 minum pada Sel, 15 Des 2026'), findsOne);
    semantics.dispose();
  });

  testWidgets('tapping near a day shows its number, and again hides it', (
    tester,
  ) async {
    await pumpChart(tester, daysWith([1, 2, 3, 4, 5, 6, 7]));

    await tapDay(tester, 2, 7);

    expect(find.text('Jum, 11 Des 2026'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);

    await tapDay(tester, 2, 7);

    expect(find.text('Jum, 11 Des 2026'), findsNothing);
  });

  testWidgets('values can be written as durations', (tester) async {
    await pumpChart(
      tester,
      daysWith([0, 90, 465]),
      valueLabel: (minutes) => '${minutes ~/ 60}j ${minutes % 60}m',
    );

    await tapDay(tester, 2, 3);

    expect(find.text('7j 45m'), findsOneWidget);
    expect(find.text('465'), findsNothing);
  });

  testWidgets('the scale makes room for longer values', (tester) async {
    final semantics = tester.ensureSemantics();
    double firstPoint() => find.semantics
        .byLabel('0 minum pada Min, 13 Des 2026')
        .evaluate()
        .single
        .rect
        .center
        .dx;

    await pumpChart(tester, daysWith([0, 90, 465]));
    final plain = firstPoint();
    await pumpChart(
      tester,
      daysWith([0, 90, 465]),
      valueLabel: (minutes) => '${minutes ~/ 60}j ${minutes % 60}m',
    );

    // "7j 45m" on the scale is wider than "465", so the line starts later.
    expect(firstPoint(), greaterThan(plain));
    semantics.dispose();
  });

  testWidgets('the number closes with its button', (tester) async {
    await pumpChart(tester, daysWith([1, 2, 3]));
    await tapDay(tester, 2, 3);
    expect(find.text('Sel, 15 Des 2026'), findsOneWidget);

    await tester.tap(find.byTooltip('Tutup'));
    await tester.pumpAndSettle();

    expect(find.text('Sel, 15 Des 2026'), findsNothing);
  });

  testWidgets('30 days ask for a tap, because their numbers are hidden', (
    tester,
  ) async {
    await pumpChart(tester, daysWith([for (var i = 0; i < 30; i++) i % 4]));

    expect(
      find.text('Ketuk titik untuk melihat nilai hari itu.'),
      findsOneWidget,
    );

    // The points are only 10 apart, so this taps past the last one, which
    // still chooses it.
    await tester.tapAt(tester.getRect(plot()).centerRight - const Offset(1, 0));
    await tester.pumpAndSettle();

    expect(find.text('Sel, 15 Des 2026'), findsOneWidget);
    expect(
      find.text('Ketuk titik untuk melihat nilai hari itu.'),
      findsNothing,
    );
  });

  testWidgets('a week has room for its numbers, so no hint', (tester) async {
    await pumpChart(tester, daysWith([1, 2, 3, 4, 5, 6, 7]));

    expect(
      find.text('Ketuk titik untuk melihat nilai hari itu.'),
      findsNothing,
    );
  });

  testWidgets('a period without feeds says so', (tester) async {
    // 30 days, which would otherwise ask for a tap.
    await pumpChart(tester, daysWith(List.filled(30, 0)));

    expect(find.text('Belum ada catatan pada periode ini.'), findsOneWidget);
    expect(
      find.text('Ketuk titik untuk melihat nilai hari itu.'),
      findsNothing,
    );
  });

  testWidgets('another period forgets the chosen day', (tester) async {
    await pumpChart(tester, daysWith([1, 2, 3]));
    await tapDay(tester, 0, 3);
    expect(find.text('Min, 13 Des 2026'), findsOneWidget);

    await pumpChart(tester, daysWith([1, 2, 3, 4, 5, 6, 7]));

    // No number at all, not just another day's.
    expect(find.byTooltip('Tutup'), findsNothing);
  });

  testWidgets('large text fits on a small phone', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await pumpChart(
      tester,
      daysWith([for (var i = 0; i < 30; i++) i * 3]),
      width: 288,
    );

    expect(tester.takeException(), isNull);
  });
}
