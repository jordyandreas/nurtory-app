import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/app/app.dart';
import 'package:nurtory/core/preferences/preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// Clears the in-memory preferences. Call it in `setUp`.
void resetPreferences() {
  SharedPreferencesAsyncPlatform.instance =
      InMemorySharedPreferencesAsync.empty();
}

/// Starts the whole app on a phone set to [phoneLocale].
Future<void> pumpApp(
  WidgetTester tester, {
  Locale phoneLocale = const Locale('id'),
}) async {
  tester.platformDispatcher.localesTestValue = [phoneLocale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);

  final preferences = await loadPreferences();
  await tester.pumpWidget(
    ProviderScope(
      // A new key makes a second call behave like an app restart.
      key: UniqueKey(),
      overrides: [preferencesProvider.overrideWithValue(preferences)],
      child: const NurtoryApp(),
    ),
  );
  await tester.pumpAndSettle();
}
