import 'package:collection/collection.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/time/clock.dart';
import 'package:nurtory/features/auth/auth_providers.dart';
import 'package:nurtory/features/pump/data/drift_pump_repository.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/pump/domain/pump_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pump_providers.g.dart';

/// The signed-in user's sessions, or null when signed out. Another user gets
/// another repository, so a screen can't keep showing the previous account.
@riverpod
PumpRepository? pumpRepository(Ref ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return null;
  return DriftPumpRepository(
    ref.watch(appDatabaseProvider),
    userId: user.id,
    clock: ref.watch(clockProvider),
  );
}

/// Newest first. Empty when signed out.
@riverpod
Stream<List<PumpEntry>> pumpEntries(Ref ref) =>
    ref.watch(pumpRepositoryProvider)?.watchAll() ?? Stream.value(const []);

/// The sessions of each date, newest first. Dates look like `2026-12-14`.
@riverpod
AsyncValue<Map<String, List<PumpEntry>>> pumpsByDate(Ref ref) => ref
    .watch(pumpEntriesProvider)
    .whenData((entries) => groupBy(entries, (entry) => entry.loggedAt.date));
