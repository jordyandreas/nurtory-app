import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_theme.dart';
import 'package:nurtory/app/theme/theme_preview.dart';

class NurtoryApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Nurtory',
    debugShowCheckedModeBanner: false,
    theme: buildAppTheme(),
    home: const ThemePreview(),
  );
}
