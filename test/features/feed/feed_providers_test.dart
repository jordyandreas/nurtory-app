import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/auth/auth_providers.dart';
import 'package:nurtory/features/auth/domain/auth_user.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/feed/feed_providers.dart';

import '../../helpers/fake_auth_repository.dart';

void main() {
  late FakeAuthRepository auth;
  late ProviderContainer container;

  final entry = FeedEntry.bottle(
    id: 'a',
    loggedAt: LogTime('2026-12-14', '08:00'),
    milk: BottleMilk.formula,
    amountMl: 90,
  );

  setUp(() {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    auth = FakeAuthRepository(currentUser: testUser);
    container = ProviderContainer.test(
      overrides: [
        appDatabaseProvider.overrideWithValue(database),
        authRepositoryProvider.overrideWithValue(auth),
      ],
    )..listen(feedEntriesProvider, (_, _) {});
  });

  Future<List<FeedEntry>> entries() async {
    await pumpEventQueue();
    return await container.read(feedEntriesProvider.future);
  }

  Future<void> save() => container.read(feedRepositoryProvider)!.save(entry);

  test('another account starts with its own feeds', () async {
    await save();
    expect(await entries(), [entry]);

    auth.setUser(const AuthUser(id: 'user-2', email: 'other@example.com'));

    expect(await entries(), isEmpty);
  });

  test('signing out removes the feeds from the phone', () async {
    await save();

    await container.read(currentUserProvider.notifier).signOut();
    expect(await entries(), isEmpty);

    auth.setUser(testUser);
    expect(await entries(), isEmpty);
  });

  test(
    'a session ended by the server hides the feeds but keeps them',
    () async {
      await save();

      auth.setUser(null);
      expect(await entries(), isEmpty);

      auth.setUser(testUser);
      expect(await entries(), [entry]);
    },
  );
}
