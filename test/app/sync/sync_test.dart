import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/sync/sync_server.dart';
import 'package:nurtory/core/widgets/log_cards.dart';
import 'package:nurtory/features/auth/domain/auth_user.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/pump/pump_providers.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';
import 'package:nurtory/features/sleep/sleep_providers.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/fake_sync_server.dart';
import '../../helpers/find_log.dart';
import '../../helpers/pump_app.dart';

void main() {
  late FakeSyncServer server;

  setUp(() {
    resetPreferences();
    server = FakeSyncServer();
  });

  void saveOnWeb(
    String id, {
    String userId = 'user-1',
    String kind = 'formula',
    String? side,
    int? minutes,
    int? amountMl,
  }) => server.rows[id] = {
    'id': id,
    'user_id': userId,
    'logged_date': '2026-12-14',
    'logged_time': '16:23:00',
    'kind': kind,
    'side': side,
    'duration_min': minutes,
    'amount_ml': amountMl,
  };

  DateTime clock() => DateTime(2026, 12, 14, 16, 30);

  Future<void> openFeeds(WidgetTester tester, [String tab = 'Susu']) async {
    await tester.tap(find.text(tab).last);
    await tester.pumpAndSettle();
  }

  testWidgets('pumping sessions sync through their own table', (tester) async {
    useTallPhone(tester);
    server.rowsOf('pump_logs')['web'] = {
      'id': 'web',
      'user_id': 'user-1',
      'logged_date': '2026-12-14',
      'logged_time': '07:00:00',
      'amount_ml': 0,
    };
    await pumpApp(tester, clock: clock, server: server);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(Scaffold).first),
    );

    final shown = container.listen(pumpEntriesProvider, (_, _) {});
    addTearDown(shown.close);
    await tester.pumpAndSettle();
    expect(shown.read().value, [
      PumpEntry(
        id: 'web',
        loggedAt: LogTime('2026-12-14', '07:00'),
        amountMl: 0,
      ),
    ]);

    // Drift needs real time, which a widget test only gives in runAsync.
    await tester.runAsync(
      () => container
          .read(pumpRepositoryProvider)!
          .save(
            PumpEntry(
              id: 'phone',
              loggedAt: LogTime('2026-12-14', '16:00'),
              amountMl: 120,
            ),
          ),
    );
    await tester.pumpAndSettle();

    expect(server.rowsOf('pump_logs')['phone']?['amount_ml'], 120);
    expect(server.rows, isEmpty);
  });

  testWidgets('sleep moments sync through their own table', (tester) async {
    useTallPhone(tester);
    server.rowsOf('sleep_logs')['web'] = {
      'id': 'web',
      'user_id': 'user-1',
      'logged_date': '2026-12-14',
      'logged_time': '13:00:00',
      'kind': 'sleep',
    };
    await pumpApp(tester, clock: clock, server: server);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(Scaffold).first),
    );
    final shown = container.listen(sleepEntriesProvider, (_, _) {});
    addTearDown(shown.close);
    await tester.pumpAndSettle();
    expect(shown.read().value, [
      SleepEntry(
        id: 'web',
        loggedAt: LogTime('2026-12-14', '13:00'),
        kind: SleepKind.sleep,
      ),
    ]);

    await tester.runAsync(
      () => container
          .read(sleepRepositoryProvider)!
          .save(
            SleepEntry(
              id: 'phone',
              loggedAt: LogTime('2026-12-14', '15:30'),
              kind: SleepKind.wake,
            ),
          ),
    );
    await tester.pumpAndSettle();

    expect(server.rowsOf('sleep_logs')['phone']?['kind'], 'wake');
    expect(server.rowsOf('pump_logs'), isEmpty);
  });

  testWidgets('shows the feeds that were saved in the web app', (tester) async {
    useTallPhone(tester);
    saveOnWeb('a', amountMl: 90);
    saveOnWeb('b', kind: 'bottle-breast');
    saveOnWeb('c', kind: 'breast', side: 'left', minutes: 15);

    await pumpApp(tester, clock: clock, server: server);
    await openFeeds(tester);

    expect(findLog('Sufor', '90 ml'), findsOneWidget);
    expect(findLog('ASI botol', ''), findsOneWidget);
    expect(findLog('Menyusui', 'Kiri · 15 menit'), findsOneWidget);
    expect(find.widgetWithText(LogCard, '16:23'), findsNWidgets(3));
  });

  testWidgets('shows them in English too', (tester) async {
    useTallPhone(tester);
    saveOnWeb('a', kind: 'breast', side: 'both', minutes: 15);

    await pumpApp(
      tester,
      clock: clock,
      server: server,
      phoneLocale: const Locale('en'),
    );
    await openFeeds(tester, 'Milk');

    expect(findLog('Nursing', 'Both · 15 min'), findsOneWidget);
    expect(find.widgetWithText(LogCard, '4:23 PM'), findsOneWidget);
  });

  testWidgets('says so when there are none', (tester) async {
    useTallPhone(tester);
    await pumpApp(tester, clock: clock, server: server);
    await openFeeds(tester);

    expect(find.text('Belum ada catatan susu.'), findsOneWidget);
  });

  testWidgets('coming back to the app brings new feeds', (tester) async {
    useTallPhone(tester);
    await pumpApp(tester, clock: clock, server: server);
    await openFeeds(tester);
    saveOnWeb('a', amountMl: 90);

    [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ].forEach(tester.binding.handleAppLifecycleStateChanged);
    await tester.pumpAndSettle();

    expect(findLog('Sufor', '90 ml'), findsOneWidget);
  });

  group('the network', () {
    late StreamController<bool> online;

    setUp(() => online = StreamController<bool>());
    tearDown(() => online.close());

    Future<void> setOnline(WidgetTester tester, bool value) async {
      online.add(value);
      await tester.pumpAndSettle();
    }

    testWidgets('coming back sends what was saved offline at once', (
      tester,
    ) async {
      useTallPhone(tester);
      server.failure = const ServerUnavailable();
      await pumpApp(
        tester,
        clock: clock,
        server: server,
        online: online.stream,
      );
      await setOnline(tester, false);
      await openFeeds(tester);
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      await tester.tap(find.text('90 ml').hitTestable());
      await tester.pump();
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
      expect(server.rows, isEmpty);
      server
        ..failure = null
        ..requests.clear();

      // Well before the next retry.
      await setOnline(tester, true);

      expect(server.sent, hasLength(1));
      expect(server.rows.values.single['amount_ml'], 90);
    });

    testWidgets('coming back brings new feeds', (tester) async {
      useTallPhone(tester);
      await pumpApp(
        tester,
        clock: clock,
        server: server,
        online: online.stream,
      );
      await openFeeds(tester);
      saveOnWeb('a', amountMl: 90);

      await setOnline(tester, false);
      await setOnline(tester, true);

      expect(findLog('Sufor', '90 ml'), findsOneWidget);
    });

    testWidgets('does not sync again while it stays online', (tester) async {
      useTallPhone(tester);
      await pumpApp(
        tester,
        clock: clock,
        server: server,
        online: online.stream,
      );
      server.requests.clear();

      // The first answer only says how things are, not that they changed.
      await setOnline(tester, true);
      await setOnline(tester, true);

      expect(server.requests, isEmpty);
    });
  });

  testWidgets('does not ask the server anything when signed out', (
    tester,
  ) async {
    useTallPhone(tester);
    await pumpApp(
      tester,
      clock: clock,
      server: server,
      auth: FakeAuthRepository(),
    );

    expect(server.requests, isEmpty);
  });

  testWidgets('another account gets its own feeds', (tester) async {
    useTallPhone(tester);
    saveOnWeb('a', amountMl: 90);
    saveOnWeb('b', userId: 'user-2', amountMl: 120);
    final auth = FakeAuthRepository(currentUser: testUser);
    await pumpApp(tester, clock: clock, server: server, auth: auth);

    auth.setUser(null);
    await tester.pumpAndSettle();
    auth.setUser(const AuthUser(id: 'user-2', email: 'other@example.com'));
    await tester.pumpAndSettle();
    await openFeeds(tester);

    expect(findLog('Sufor', '120 ml'), findsOneWidget);
    expect(findLog('Sufor', '90 ml'), findsNothing);
  });
}
