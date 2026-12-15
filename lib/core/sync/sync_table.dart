/// A table that is kept equal to the server's. Each feature adds its own.
abstract interface class SyncTable {
  /// The same name on this phone and on the server.
  String get name;

  /// The log as the server expects it, or null when it is not on this phone.
  Future<Map<String, Object?>?> rowForServer(String userId, String logId);
}
