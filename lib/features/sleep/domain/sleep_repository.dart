import 'package:nurtory/features/sleep/domain/sleep_entry.dart';

/// The sleep moments of one account. Everything works offline.
abstract interface class SleepRepository {
  /// All moments, newest first. Emits again after every change.
  Stream<List<SleepEntry>> watchAll();

  /// Adds the moment, or replaces the one with the same id.
  Future<void> save(SleepEntry entry);

  Future<void> delete(String id);
}
