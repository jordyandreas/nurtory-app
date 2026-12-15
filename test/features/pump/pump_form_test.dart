import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/share/whatsapp.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/pump/domain/pump_repository.dart';
import 'package:nurtory/features/pump/presentation/pump_form.dart';
import 'package:nurtory/features/pump/pump_providers.dart';

import '../../helpers/pump_app.dart';

void main() {
  setUp(resetPreferences);

  late List<String> shared;

  /// What was saved on the phone, newest first.
  late List<PumpEntry> Function() saved;

  Future<void> openForm(
    WidgetTester tester, {
    bool isSmallPhone = false,
    Locale phoneLocale = const Locale('id'),
    PumpRepository? repository,
  }) async {
    shared = [];
    if (!isSmallPhone) useTallPhone(tester);
    await pumpApp(
      tester,
      phoneLocale: phoneLocale,
      clock: () => DateTime(2026, 12, 14, 16, 23),
      overrides: [
        shareOnWhatsAppProvider.overrideWithValue((text) async {
          shared.add(text);
          return true;
        }),
        if (repository != null)
          pumpRepositoryProvider.overrideWithValue(repository),
      ],
    );
    final container = ProviderScope.containerOf(
      tester.element(find.byType(Scaffold).first),
    );
    final pumps = container.listen(pumpEntriesProvider, (_, _) {});
    addTearDown(pumps.close);
    saved = () => pumps.read().value ?? const [];

    await tester.tap(find.byType(NavigationDestination).at(3));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String text) async {
    final target = find.text(text).hitTestable();
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  final saveButton = find.byType(FilledButton);
  bool canSave(WidgetTester tester) =>
      tester.widget<FilledButton>(saveButton).enabled;

  Future<void> save(WidgetTester tester) async {
    await tester.tap(saveButton);
    await tester.pumpAndSettle();
  }

  testWidgets('a session takes two taps', (tester) async {
    await openForm(tester);
    expect(find.text('Catat pompa'), findsWidgets);
    expect(canSave(tester), isFalse);

    await tap(tester, '120 ml');
    await save(tester);

    expect(find.byType(PumpForm), findsNothing);
    expect(find.text('Pompa tercatat'), findsOneWidget);
    expect(saved(), [
      PumpEntry(
        id: saved().single.id,
        loggedAt: LogTime('2026-12-14', '16:23'),
        amountMl: 120,
      ),
    ]);
  });

  testWidgets('a session that gave nothing can be logged', (tester) async {
    await openForm(tester);

    await tester.enterText(find.byType(TextField), '0');
    await tester.pump();
    await save(tester);

    expect(saved().single.amountMl, 0);
  });

  testWidgets('only saves amounts the server accepts', (tester) async {
    await openForm(tester);

    for (final (text, allowed) in [
      ('0', true),
      ('2000', true),
      ('2001', false),
      ('', false),
    ]) {
      await tester.enterText(find.byType(TextField), text);
      await tester.pump();
      expect(canSave(tester), allowed, reason: text);
    }
  });

  testWidgets('the message offers WhatsApp with the web text', (tester) async {
    await openForm(tester);
    await tap(tester, '90 ml');
    await save(tester);

    await tester.tap(find.text('WhatsApp'));
    await tester.pumpAndSettle();

    expect(shared, ['Pompa · 16:23\n90 ml']);
  });

  testWidgets('the date can be changed, but not to the future', (tester) async {
    await openForm(tester, phoneLocale: const Locale('en'));
    expect(find.text('Log pump'), findsWidgets);
    await tap(tester, '90 ml');

    await tap(tester, 'Dec 14, 2026');
    await tap(tester, '15');
    await tap(tester, 'OK');
    expect(find.text('Dec 14, 2026'), findsOneWidget);

    await tap(tester, 'Dec 14, 2026');
    await tap(tester, '12');
    await tap(tester, 'OK');
    await save(tester);

    expect(find.text('Pump logged'), findsOneWidget);
    expect(saved().single.loggedAt, LogTime('2026-12-12', '16:23'));
  });

  testWidgets('a failed save keeps the form open to try again', (tester) async {
    final repository = _BrokenRepository();
    await openForm(tester, repository: repository);
    await tap(tester, '90 ml');

    await save(tester);
    expect(find.text('Catatan tidak tersimpan. Coba lagi.'), findsOneWidget);
    expect(find.text('90'), findsOneWidget);

    repository.isBroken = false;
    await save(tester);
    expect(find.byType(PumpForm), findsNothing);
    expect(find.text('Pompa tercatat'), findsOneWidget);
  });

  testWidgets('closing the form saves nothing', (tester) async {
    await openForm(tester);
    await tap(tester, '90 ml');

    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    expect(find.byType(PumpForm), findsNothing);
    expect(saved(), isEmpty);
  });

  testWidgets('meets the touch target and label guidelines', (tester) async {
    final semantics = tester.ensureSemantics();
    await openForm(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    semantics.dispose();
  });

  testWidgets('fits a small phone with the keyboard and 200% text', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1
      ..viewInsets = const FakeViewPadding(bottom: 216);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await openForm(tester, isSmallPhone: true);

    expect(tester.takeException(), isNull);
    expect(tester.getRect(saveButton).bottom, lessThanOrEqualTo(568 - 216));
  });
}

class _BrokenRepository implements PumpRepository {
  bool isBroken = true;

  @override
  Future<void> save(PumpEntry entry) async {
    if (isBroken) throw Exception('disk full');
  }

  @override
  Future<void> delete(String id) async {}

  @override
  Stream<List<PumpEntry>> watchAll() => Stream.value(const []);
}
