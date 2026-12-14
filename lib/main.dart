import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nurtory/app/app.dart';
import 'package:nurtory/core/preferences/preferences.dart';
import 'package:nurtory/core/supabase/supabase.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    final nunito = await rootBundle.loadString('assets/fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks(const ['Nunito'], nunito);
    final lucide = await rootBundle.loadString(
      'assets/icons/LUCIDE_LICENSE.txt',
    );
    yield LicenseEntryWithLineBreaks(const ['Lucide'], lucide);
  });

  final (preferences, _) = await (loadPreferences(), initializeSupabase()).wait;
  runApp(
    ProviderScope(
      overrides: [preferencesProvider.overrideWithValue(preferences)],
      child: const NurtoryApp(),
    ),
  );
}
