import 'package:nurtory/features/pump/domain/pump_entry.dart';

/// The pumping sessions of one account. Everything works offline.
abstract interface class PumpRepository {
  /// All sessions, newest first. Emits again after every change.
  Stream<List<PumpEntry>> watchAll();

  /// Adds the session, or replaces the one with the same id.
  Future<void> save(PumpEntry entry);

  Future<void> delete(String id);
}
