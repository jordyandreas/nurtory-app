import 'package:nurtory/features/feed/domain/feed_entry.dart';

/// The feeds of one account. Everything works offline.
abstract interface class FeedRepository {
  /// All feeds, newest first. Emits again after every change.
  Stream<List<FeedEntry>> watchAll();

  /// Adds the feed, or replaces the one with the same id.
  Future<void> save(FeedEntry entry);

  Future<void> delete(String id);
}
