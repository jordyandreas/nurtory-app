import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/share/whatsapp.dart';
import 'package:nurtory/core/sync/sync_server.dart';
import 'package:nurtory/core/widgets/log_cards.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/feed/domain/feed_repository.dart';
import 'package:nurtory/features/feed/feed_providers.dart';
import 'package:nurtory/features/feed/presentation/feed_form.dart';

import '../../helpers/fake_sync_server.dart';
import '../../helpers/find_log.dart';
import '../../helpers/pump_app.dart';

void main() {
  late FakeSyncServer server;
  late List<String> shared;
  late bool canShare;

  setUp(() {
    resetPreferences();
    server = FakeSyncServer();
    shared = [];
    canShare = true;
  });

  void feed(
    String id, {
    String kind = 'formula',
    String time = '08:00',
    String? side,
    int? minutes,
    int? amountMl = 60,
  }) => server.rows[id] = {
    'id': id,
    'user_id': 'user-1',
    'logged_date': '2026-12-14',
    'logged_time': '$time:00',
    'kind': kind,
    'side': side,
    'duration_min': minutes,
    'amount_ml': amountMl,
  };

  Future<void> openFeeds(
    WidgetTester tester, {
    FeedRepository? repository,
  }) async {
    useTallPhone(tester);
    await pumpApp(
      tester,
      server: server,
      clock: () => DateTime(2026, 12, 14, 16, 30),
      overrides: [
        shareOnWhatsAppProvider.overrideWithValue((text) async {
          shared.add(text);
          return canShare;
        }),
        if (repository != null)
          feedRepositoryProvider.overrideWithValue(repository),
      ],
    );
    await tester.tap(find.byType(NavigationDestination).at(1));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder target) async {
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  Future<void> choose(WidgetTester tester, String action) async {
    await tap(tester, find.byTooltip('Pilihan').first);
    await tap(tester, find.text(action));
  }

  testWidgets('tapping a feed opens it to change', (tester) async {
    feed('a');
    feed('b', time: '11:00');
    await openFeeds(tester);

    await tap(tester, findLog('Sufor', '60 ml').last);
    expect(find.text('Ubah susu'), findsOneWidget);
    expect(find.text('60'), findsOneWidget);
    expect(find.text('08:00'), findsWidgets);

    await tester.enterText(find.byType(TextField), '120');
    await tap(tester, find.text('Simpan perubahan'));

    expect(find.byType(FeedForm), findsNothing);
    expect(find.text('Susu diperbarui'), findsOneWidget);
    expect(findLog('Sufor', '120 ml'), findsOneWidget);
    expect(find.byType(LogCard), findsNWidgets(2));
    // The same row changed on the server, no new one was added.
    expect(server.rows.keys, unorderedEquals(['a', 'b']));
    expect(server.rows['a']!['amount_ml'], 120);
  });

  testWidgets('a nursing feed opens with its side and minutes', (tester) async {
    feed('a', kind: 'breast', side: 'right', minutes: 15, amountMl: null);
    await openFeeds(tester);

    await choose(tester, 'Ubah');

    final selected = tester
        .widgetList<ChoiceChip>(find.byType(ChoiceChip))
        .where((chip) => chip.selected)
        .map((chip) => (chip.label as Text).data);
    expect(selected, ['Menyusui', 'Kanan', '15m']);
  });

  testWidgets('a nursing feed from the web without a side can be changed', (
    tester,
  ) async {
    feed('a', kind: 'breast', amountMl: null);
    await openFeeds(tester);
    expect(findLog('Menyusui', ''), findsOneWidget);

    await choose(tester, 'Ubah');
    await tap(tester, find.text('20m'));
    await tap(tester, find.text('Simpan perubahan'));

    expect(findLog('Menyusui', 'Kiri · 20 menit'), findsOneWidget);
  });

  testWidgets('deleting asks first', (tester) async {
    feed('a');
    await openFeeds(tester);

    await choose(tester, 'Hapus');
    expect(find.text('Hapus catatan ini?'), findsOneWidget);
    await tap(tester, find.text('Batal'));
    expect(findLog('Sufor', '60 ml'), findsOneWidget);

    await choose(tester, 'Hapus');
    await tap(tester, find.widgetWithText(TextButton, 'Hapus'));

    expect(find.byType(LogCard), findsNothing);
    expect(find.text('Susu dihapus'), findsOneWidget);
    expect(server.rows, isEmpty);
  });

  testWidgets('a failed delete keeps the feed and says so', (tester) async {
    final repository = _BrokenRepository();
    await openFeeds(tester, repository: repository);

    await choose(tester, 'Hapus');
    await tap(tester, find.widgetWithText(TextButton, 'Hapus'));

    expect(find.text('Catatan tidak terhapus. Coba lagi.'), findsOneWidget);
    expect(find.byType(LogCard), findsOneWidget);
  });

  testWidgets('a feed is shared like in the web app', (tester) async {
    feed('a', kind: 'breast', side: 'left', minutes: 15, amountMl: null);
    await openFeeds(tester);

    await choose(tester, 'Kirim ke WhatsApp');

    expect(shared, ['Susu · 08:00\nMenyusui · Kiri · 15 menit']);
  });

  testWidgets('says so when WhatsApp does not open', (tester) async {
    feed('a');
    canShare = false;
    await openFeeds(tester);

    await choose(tester, 'Kirim ke WhatsApp');

    expect(find.text('WhatsApp tidak bisa dibuka.'), findsOneWidget);
  });

  testWidgets('a new feed can be sent right after saving it', (tester) async {
    await openFeeds(tester);

    await tap(tester, find.byType(FloatingActionButton));
    await tap(tester, find.text('90 ml'));
    await tap(tester, find.widgetWithText(FilledButton, 'Catat susu'));
    await tap(tester, find.widgetWithText(SnackBarAction, 'WhatsApp'));

    expect(shared, ['Susu · 16:30\nASI botol · 90 ml']);
  });

  testWidgets('a message stays on its own tab', (tester) async {
    await openFeeds(tester);
    await tap(tester, find.byType(FloatingActionButton));
    await tap(tester, find.text('90 ml'));
    await tap(tester, find.widgetWithText(FilledButton, 'Catat susu'));

    await tap(tester, find.byType(NavigationDestination).first);

    expect(find.text('Susu tercatat'), findsNothing);
  });

  testWidgets('the menu has a label for screen readers', (tester) async {
    final semantics = tester.ensureSemantics();
    feed('a');
    await openFeeds(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    semantics.dispose();
  });

  group('signing out', () {
    Future<void> signOut(WidgetTester tester) async {
      await tap(tester, find.byType(NavigationDestination).first);
      await tap(tester, find.byTooltip('Akun'));
      await tap(tester, find.text('Keluar'));
    }

    testWidgets('warns about feeds that were not sent', (tester) async {
      server.failure = const ServerUnavailable();
      await openFeeds(tester);
      for (final amount in ['90 ml', '120 ml']) {
        await tap(tester, find.byType(FloatingActionButton));
        await tap(tester, find.text(amount));
        await tap(tester, find.widgetWithText(FilledButton, 'Catat susu'));
      }

      await signOut(tester);
      expect(find.text('2 catatan belum terkirim'), findsOneWidget);
      expect(
        find.text(
          'Kalau keluar sekarang, 2 catatan itu terhapus dari HP ini dan '
          'tidak bisa dikembalikan.',
        ),
        findsOneWidget,
      );
      await tap(tester, find.text('Batal'));
      // Still signed in, with the feeds.
      expect(find.text('Keluar'), findsOneWidget);

      await tap(tester, find.text('Keluar'));
      await tap(tester, find.text('Tetap keluar'));
      expect(find.text('Masuk'), findsWidgets);
    });

    testWidgets('signs out right away when everything was sent', (
      tester,
    ) async {
      await openFeeds(tester);
      await tap(tester, find.byType(FloatingActionButton));
      await tap(tester, find.text('90 ml'));
      await tap(tester, find.widgetWithText(FilledButton, 'Catat susu'));
      expect(server.rows, hasLength(1));

      await signOut(tester);

      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Masuk'), findsWidgets);
    });
  });
}

class _BrokenRepository implements FeedRepository {
  @override
  Stream<List<FeedEntry>> watchAll() => Stream.value([
    FeedEntry.bottle(
      id: 'a',
      loggedAt: LogTime('2026-12-14', '08:00'),
      milk: BottleMilk.formula,
      amountMl: 60,
    ),
  ]);

  @override
  Future<void> save(FeedEntry entry) async {}

  @override
  Future<void> delete(String id) async => throw Exception('disk full');
}
