import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/app/app.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/preferences/preferences.dart';
import 'package:nurtory/features/auth/auth_providers.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import 'fake_auth_repository.dart';

/// Clears the in-memory preferences. Call it in `setUp`.
void resetPreferences() {
  SharedPreferencesAsyncPlatform.instance =
      InMemorySharedPreferencesAsync.empty();
}

/// Starts the whole app on a phone set to [phoneLocale]. Signed in as
/// [testUser] unless [auth] says otherwise.
Future<void> pumpApp(
  WidgetTester tester, {
  Locale phoneLocale = const Locale('id'),
  FakeAuthRepository? auth,
}) async {
  tester.platformDispatcher.localesTestValue = [phoneLocale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);

  final preferences = await loadPreferences();
  await tester.pumpWidget(
    ProviderScope(
      // A new key makes a second call behave like an app restart.
      key: UniqueKey(),
      overrides: [
        preferencesProvider.overrideWithValue(preferences),
        appDatabaseProvider.overrideWith((ref) {
          final database = AppDatabase(NativeDatabase.memory());
          ref.onDispose(database.close);
          return database;
        }),
        authRepositoryProvider.overrideWithValue(
          auth ?? FakeAuthRepository(currentUser: testUser),
        ),
      ],
      child: const NurtoryApp(),
    ),
  );
  await tester.pumpAndSettle();
}
