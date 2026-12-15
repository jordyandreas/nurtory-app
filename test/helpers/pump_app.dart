import 'package:drift/drift.dart' show DatabaseConnection, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/app/app.dart';
import 'package:nurtory/app/sync/sync_providers.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/preferences/preferences.dart';
import 'package:nurtory/core/sync/online.dart';
import 'package:nurtory/core/sync/sync_server.dart';
import 'package:nurtory/core/time/clock.dart';
import 'package:nurtory/features/auth/auth_providers.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import 'fake_auth_repository.dart';
import 'fake_sync_server.dart';

/// Clears the in-memory preferences. Call it in `setUp`.
void resetPreferences() {
  SharedPreferencesAsyncPlatform.instance =
      InMemorySharedPreferencesAsync.empty();
}

/// A phone tall enough to show a whole screen at once. Lists only build what
/// is in view, so a test could not find the rest.
void useTallPhone(WidgetTester tester) {
  tester.view
    ..physicalSize = const Size(400, 1600)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// Starts the whole app on a phone set to [phoneLocale]. Signed in as
/// [testUser] unless [auth] says otherwise, with nothing on the [server].
Future<void> pumpApp(
  WidgetTester tester, {
  Locale phoneLocale = const Locale('id'),
  FakeAuthRepository? auth,
  SyncServer? server,
  Stream<bool>? online,
  Clock clock = DateTime.now,
  List<Override> overrides = const [],
}) async {
  tester.platformDispatcher.localesTestValue = [phoneLocale];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);

  // Every call gets its own database in memory, so two can't clash.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  final preferences = await loadPreferences();
  await tester.pumpWidget(
    ProviderScope(
      // A new key makes a second call behave like an app restart.
      key: UniqueKey(),
      overrides: [
        preferencesProvider.overrideWithValue(preferences),
        appDatabaseProvider.overrideWith((ref) {
          final database = AppDatabase(
            DatabaseConnection(
              NativeDatabase.memory(),
              // Otherwise Drift leaves a timer behind, which fails the test.
              closeStreamsSynchronously: true,
            ),
          );
          ref.onDispose(database.close);
          return database;
        }),
        clockProvider.overrideWithValue(clock),
        syncServerProvider.overrideWithValue(server ?? FakeSyncServer()),
        // The real one asks the phone, which a test can't.
        onlineProvider.overrideWith((ref) => online ?? const Stream.empty()),
        authRepositoryProvider.overrideWithValue(
          auth ?? FakeAuthRepository(currentUser: testUser),
        ),
        ...overrides,
      ],
      child: const NurtoryApp(),
    ),
  );
  await tester.pumpAndSettle();
}
