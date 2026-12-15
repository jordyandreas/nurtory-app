import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_theme.dart';
import 'package:nurtory/core/widgets/stat_tile.dart';

import '../../helpers/real_font.dart';

void main() {
  setUpAll(loadRealFont);

  testWidgets('a long number stays on one line in a row of three', (
    tester,
  ) async {
    // As wide as the summary card on an iPhone 17.
    tester.view
      ..physicalSize = const Size(338, 400)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final tone = AppColors.light.feed;

    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: Material(
          child: Align(
            alignment: Alignment.topCenter,
            child: StatRow([
              StatTile(value: '5h 3m', label: 'Average', tone: tone),
              StatTile(value: '1h 38m', label: 'Shortest', tone: tone),
              StatTile(value: '11h 49m', label: 'Longest', tone: tone),
            ]),
          ),
        ),
      ),
    );

    final short = tester.getSize(find.text('5h 3m'));
    final long = tester.getSize(find.text('11h 49m'));
    expect(long.height, short.height);
    expect(tester.takeException(), isNull);
  });
}
