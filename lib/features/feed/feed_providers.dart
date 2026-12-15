import 'package:collection/collection.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/time/clock.dart';
import 'package:nurtory/features/auth/auth_providers.dart';
import 'package:nurtory/features/feed/data/drift_feed_repository.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/feed/domain/feed_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'feed_providers.g.dart';

/// The signed-in user's feeds, or null when signed out. Another user gets
/// another repository, so a screen can't keep showing the previous account.
@riverpod
FeedRepository? feedRepository(Ref ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return null;
  return DriftFeedRepository(
    ref.watch(appDatabaseProvider),
    userId: user.id,
    clock: ref.watch(clockProvider),
  );
}

/// Newest first. Empty when signed out.
@riverpod
Stream<List<FeedEntry>> feedEntries(Ref ref) =>
    ref.watch(feedRepositoryProvider)?.watchAll() ?? Stream.value(const []);

/// The feeds of each date, newest first. Dates look like `2026-12-14`.
@riverpod
AsyncValue<Map<String, List<FeedEntry>>> feedsByDate(Ref ref) => ref
    .watch(feedEntriesProvider)
    .whenData((entries) => groupBy(entries, (entry) => entry.loggedAt.date));
