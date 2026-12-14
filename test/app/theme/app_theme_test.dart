import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/app.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_theme.dart';

double contrast(Color a, Color b) {
  final lighter = max(a.computeLuminance(), b.computeLuminance());
  final darker = min(a.computeLuminance(), b.computeLuminance());
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  final scheme = buildAppTheme().colorScheme;
  const colors = AppColors.light;

  group('text contrast is at least 4.5:1', () {
    final pairs = <String, (Color, Color)>{
      'text on background': (scheme.onSurface, scheme.surface),
      'muted text on background': (scheme.onSurfaceVariant, scheme.surface),
      'muted text on muted fill': (
        scheme.onSurfaceVariant,
        scheme.surfaceContainerHighest,
      ),
      'primary text on background': (scheme.primary, scheme.surface),
      'button label': (scheme.onPrimary, scheme.primary),
      'error text on background': (scheme.error, scheme.surface),
      'lilac': (colors.lilac.foreground, colors.lilac.background),
      'sky': (colors.sky.foreground, colors.sky.background),
      'mint': (colors.mint.foreground, colors.mint.background),
      'feed': (colors.feed.foreground, colors.feed.background),
      'pump': (colors.pump.foreground, colors.pump.background),
      'diaper': (colors.diaper.foreground, colors.diaper.background),
      'sleep': (colors.sleep.foreground, colors.sleep.background),
    };

    for (final MapEntry(key: name, value: (a, b)) in pairs.entries) {
      test(name, () => expect(contrast(a, b), greaterThanOrEqualTo(4.5)));
    }
  });

  test('input borders reach 3:1 against the screen', () {
    expect(contrast(scheme.outline, scheme.surface), greaterThanOrEqualTo(3));
  });

  test('component themes get a real font size', () {
    final theme = buildAppTheme();

    expect(theme.appBarTheme.titleTextStyle!.fontSize, 22);
    expect(theme.navigationBarTheme.labelTextStyle!.resolve({})!.fontSize, 12);
    expect(theme.snackBarTheme.contentTextStyle!.fontSize, 14);
  });

  testWidgets('controls meet the touch target guidelines', (tester) async {
    await tester.pumpWidget(const NurtoryApp());

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
  });

  testWidgets('a small phone at 200% text size does not overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(const NurtoryApp());
    await tester.drag(find.byType(ListView), const Offset(0, -2000));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
