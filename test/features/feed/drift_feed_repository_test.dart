import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/database/app_database.dart';
import 'package:nurtory/core/database/tables.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/features/feed/data/drift_feed_repository.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';

void main() {
  late AppDatabase database;
  late DateTime now;
  late DriftFeedRepository feeds;

  DriftFeedRepository feedsOf(String userId) =>
      DriftFeedRepository(database, userId: userId, clock: () => now);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    now = DateTime.utc(2026, 12, 14, 8);
    feeds = feedsOf('user-1');
  });

  FeedEntry bottle(
    String id, {
    String date = '2026-12-14',
    String time = '08:00',
    int amountMl = 90,
  }) => FeedEntry.bottle(
    id: id,
    loggedAt: LogTime(date, time),
    milk: BottleMilk.formula,
    amountMl: amountMl,
  );

  Future<List<String>> savedIds() async => [
    for (final entry in await feeds.watchAll().first) entry.id,
  ];

  group('feeds', () {
    final at = LogTime('2026-12-14', '08:00');
    final examples = [
      FeedEntry.nursing(id: 'a', loggedAt: at),
      for (final side in FeedSide.values)
        FeedEntry.nursing(id: 'a', loggedAt: at, side: side, minutes: 15),
      FeedEntry.bottle(id: 'a', loggedAt: at, milk: BottleMilk.formula),
      for (final milk in BottleMilk.values)
        FeedEntry.bottle(id: 'a', loggedAt: at, milk: milk, amountMl: 90),
    ];
    for (final entry in examples) {
      test('come back as they were saved: $entry', () async {
        await feeds.save(entry);

        expect(await feeds.watchAll().first, [entry]);
      });
    }

    test('are stored with the names the server uses', () async {
      await feeds.save(
        FeedEntry.nursing(id: 'a', loggedAt: at, side: FeedSide.both),
      );
      for (final milk in BottleMilk.values) {
        await feeds.save(
          FeedEntry.bottle(id: milk.name, loggedAt: at, milk: milk),
        );
      }

      final rows = await database.select(database.feedLogs).get();
      expect(
        {for (final row in rows) row.id: (row.kind, row.side)},
        {
          'a': ('breast', 'both'),
          'breastMilk': ('bottle-breast', null),
          'formula': ('formula', null),
        },
      );
    });

    test('with values from a newer version fall back like the web', () async {
      FeedLogsCompanion row(String id, String kind) => FeedLogsCompanion.insert(
        id: id,
        userId: 'user-1',
        loggedDate: '2026-12-14',
        loggedTime: '08:00',
        kind: kind,
        side: const Value('unknown'),
        createdAt: now,
      );
      await database.into(database.feedLogs).insert(row('b', 'unknown'));
      await database.into(database.feedLogs).insert(row('a', 'breast'));

      expect(await feeds.watchAll().first, [
        FeedEntry.bottle(id: 'b', loggedAt: at, milk: BottleMilk.breastMilk),
        FeedEntry.nursing(id: 'a', loggedAt: at),
      ]);
    });
  });

  group('order', () {
    test('is by date, then by time', () async {
      await feeds.save(bottle('old', date: '2026-12-13', time: '23:00'));
      await feeds.save(bottle('late', time: '09:00'));
      await feeds.save(bottle('early', time: '07:00'));

      expect(await savedIds(), ['late', 'early', 'old']);
    });

    test('in the same minute puts the last saved first', () async {
      await feeds.save(bottle('b'));
      now = now.add(const Duration(microseconds: 1));
      await feeds.save(bottle('a'));

      expect(await savedIds(), ['a', 'b']);
    });

    test('does not change when a feed is edited', () async {
      await feeds.save(bottle('first'));
      now = now.add(const Duration(minutes: 1));
      await feeds.save(bottle('second'));
      now = now.add(const Duration(minutes: 1));
      await feeds.save(bottle('first', amountMl: 120));

      expect(await savedIds(), ['second', 'first']);
    });
  });

  test('changing nursing into a bottle clears the side and minutes', () async {
    await feeds.save(
      FeedEntry.nursing(
        id: 'a',
        loggedAt: LogTime('2026-12-14', '08:00'),
        side: FeedSide.left,
        minutes: 15,
      ),
    );
    await feeds.save(bottle('a'));

    final row = await database.select(database.feedLogs).getSingle();
    expect((row.side, row.durationMin, row.amountMl), (null, null, 90));
  });

  test('watching emits after every change', () async {
    final counts = feeds.watchAll().map((entries) => entries.length);
    final expectation = expectLater(counts, emitsInOrder([0, 1, 0]));

    await pumpEventQueue();
    await feeds.save(bottle('a'));
    await pumpEventQueue();
    await feeds.delete('a');

    await expectation;
  });

  group('outbox', () {
    Future<List<OutboxEntry>> outbox() =>
        database.select(database.outbox).get();

    test('keeps only the latest change to a feed', () async {
      await feeds.save(bottle('a'));
      final first = (await outbox()).single;
      expect(first.logTable, 'feed_logs');
      expect(first.userId, 'user-1');
      expect(first.action, OutboxAction.save);

      await feeds.save(bottle('a', amountMl: 120));
      final second = (await outbox()).single;
      expect(second.sequence, greaterThan(first.sequence));

      await feeds.delete('a');
      final third = (await outbox()).single;
      expect(third.sequence, greaterThan(second.sequence));
      expect(third.action, OutboxAction.delete);
    });

    test('never reuses a number, even after it was emptied', () async {
      await feeds.save(bottle('a'));
      final first = (await outbox()).single;
      await database.delete(database.outbox).go();

      await feeds.save(bottle('a'));

      expect((await outbox()).single.sequence, greaterThan(first.sequence));
    });

    test('and the feed are written together or not at all', () async {
      await feeds.save(bottle('kept'));
      await database.customStatement('DROP TABLE outbox');

      await expectLater(feeds.save(bottle('new')), throwsA(anything));
      await expectLater(feeds.delete('kept'), throwsA(anything));

      expect(await savedIds(), ['kept']);
    });
  });

  group('two accounts on one phone', () {
    test("don't see or change each other's feeds", () async {
      final others = feedsOf('user-2');
      await feeds.save(bottle('a'));
      await others.save(bottle('a', amountMl: 120));
      await others.save(bottle('b'));

      await feeds.delete('b');
      await feeds.delete('a');

      expect(await savedIds(), isEmpty);
      expect(await others.watchAll().first, [
        bottle('b'),
        bottle('a', amountMl: 120),
      ]);
    });
  });
}
