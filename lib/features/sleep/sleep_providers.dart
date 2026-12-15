import 'package:collection/collection.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/time/clock.dart';
import 'package:nurtory/features/auth/auth_providers.dart';
import 'package:nurtory/features/sleep/data/drift_sleep_repository.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sleep_providers.g.dart';

/// The signed-in user's moments, or null when signed out. Another user gets
/// another repository, so a screen can't keep showing the previous account.
@riverpod
SleepRepository? sleepRepository(Ref ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return null;
  return DriftSleepRepository(
    ref.watch(appDatabaseProvider),
    userId: user.id,
    clock: ref.watch(clockProvider),
  );
}

/// Newest first. Empty when signed out.
@riverpod
Stream<List<SleepEntry>> sleepEntries(Ref ref) =>
    ref.watch(sleepRepositoryProvider)?.watchAll() ?? Stream.value(const []);

/// The moments of each date, newest first. Dates look like `2026-12-14`.
@riverpod
AsyncValue<Map<String, List<SleepEntry>>> sleepsByDate(Ref ref) => ref
    .watch(sleepEntriesProvider)
    .whenData((entries) => groupBy(entries, (entry) => entry.loggedAt.date));
