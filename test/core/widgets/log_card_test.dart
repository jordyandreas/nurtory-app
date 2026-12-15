import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_theme.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/log_cards.dart';

void main() {
  // The font that tests use by default is much wider than the real one.
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeDateFormatting();
    final nunito = FontLoader('Nunito')
      ..addFont(rootBundle.load('assets/fonts/Nunito-Variable.ttf'));
    await nunito.load();
  });

  testWidgets('the icons line up, however long the time is', (tester) async {
    // AM and PM are written in English, which is the default here.
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        home: Column(
          children: [
            for (final time in ['01:11', '10:08', '12:08', '22:00'])
              LogCard(
                loggedAt: LogTime('2026-12-14', time),
                icon: AppIcons.feed,
                tone: AppColors.light.feed,
                title: 'Formula',
                details: '90 ml',
              ),
          ],
        ),
      ),
    );

    final icons = find.byType(AppIcon);
    expect({
      for (var i = 0; i < 4; i++) tester.getTopLeft(icons.at(i)).dx,
    }, hasLength(1));
  });
}
