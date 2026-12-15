import 'package:drift/drift.dart';

/// A copy of the server's `feed_logs`. Values keep the server's form, so a row
/// means the same thing here, on the server, and in the web app.
@DataClassName('FeedRow')
@TableIndex(
  name: 'feed_logs_user_date',
  columns: {#userId, #loggedDate, #loggedTime},
)
class FeedLogs extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();

  /// `yyyy-MM-dd` and `HH:mm` on the phone's clock, never converted to UTC.
  TextColumn get loggedDate => text()();
  TextColumn get loggedTime => text()();

  TextColumn get kind => text()();
  TextColumn get side => text().nullable()();
  IntColumn get durationMin => integer().nullable()();
  IntColumn get amountMl => integer().nullable()();

  /// Set by this phone until the server's own value arrives. Only used to
  /// order logs that share a minute.
  IntColumn get createdAt => integer().map(const MicrosecondsConverter())();

  @override
  Set<Column> get primaryKey => {userId, id};
}

/// A copy of the server's `pump_logs`, kept like [FeedLogs].
@DataClassName('PumpRow')
@TableIndex(
  name: 'pump_logs_user_date',
  columns: {#userId, #loggedDate, #loggedTime},
)
class PumpLogs extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get loggedDate => text()();
  TextColumn get loggedTime => text()();
  IntColumn get amountMl => integer()();
  IntColumn get createdAt => integer().map(const MicrosecondsConverter())();

  @override
  Set<Column> get primaryKey => {userId, id};
}

/// A copy of the server's `sleep_logs`, kept like [FeedLogs]. Each row is a
/// moment, `sleep` or `wake`, not a whole sleep.
@DataClassName('SleepRow')
@TableIndex(
  name: 'sleep_logs_user_date',
  columns: {#userId, #loggedDate, #loggedTime},
)
class SleepLogs extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get loggedDate => text()();
  TextColumn get loggedTime => text()();
  TextColumn get kind => text()();
  IntColumn get createdAt => integer().map(const MicrosecondsConverter())();

  @override
  Set<Column> get primaryKey => {userId, id};
}

enum OutboxAction { save, delete }

/// Changes the server doesn't have yet.
///
/// A log has at most one entry, for its latest change. The log's values are
/// not copied here: a save sends the log as it is at that moment.
@DataClassName('OutboxEntry')
class Outbox extends Table {
  /// Never reused. A newer change to the same log gets a new number, so
  /// finishing an older upload can't remove it from the queue.
  IntColumn get sequence => integer().autoIncrement()();

  TextColumn get userId => text()();
  TextColumn get logTable => text()();
  TextColumn get logId => text()();
  TextColumn get action => textEnum<OutboxAction>()();

  /// Why the server refused this change, or null while it waits to be sent.
  /// Changing the log again puts it back in the queue.
  TextColumn get rejection => text().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {userId, logTable, logId},
  ];
}

/// Keeps the microseconds that Postgres sends. Drift's own date column rounds
/// to seconds, which would lose the order of two quick saves.
class MicrosecondsConverter extends TypeConverter<DateTime, int> {
  const new();

  @override
  DateTime fromSql(int fromDb) =>
      DateTime.fromMicrosecondsSinceEpoch(fromDb, isUtc: true);

  @override
  int toSql(DateTime value) => value.microsecondsSinceEpoch;
}
