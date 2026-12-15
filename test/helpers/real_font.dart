import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

/// Loads the app's font for a test about how much fits. The font that tests
/// use by default is much wider than the real one. Call it in `setUpAll`.
Future<void> loadRealFont() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  final nunito = FontLoader('Nunito')
    ..addFont(rootBundle.load('assets/fonts/Nunito-Variable.ttf'));
  await nunito.load();
}
