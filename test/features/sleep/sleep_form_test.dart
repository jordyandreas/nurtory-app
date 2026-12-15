import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/share/whatsapp.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';
import 'package:nurtory/features/sleep/presentation/sleep_form.dart';
import 'package:nurtory/features/sleep/sleep_providers.dart';

import '../../helpers/pump_app.dart';

SleepEntry _moment(String id, String time, SleepKind kind) =>
    SleepEntry(id: id, loggedAt: LogTime('2026-12-14', time), kind: kind);

void main() {
  setUp(resetPreferences);

  late List<String> shared;
  late ProviderContainer container;

  /// What was saved on the phone, newest first.
  late List<SleepEntry> Function() saved;

  /// Starts the app at 16:23 on the Sleep tab with [before] already logged.
  Future<void> startApp(
    WidgetTester tester, {
    List<SleepEntry> before = const [],
    bool isSmallPhone = false,
    Locale phoneLocale = const Locale('id'),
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
      ],
    );
    container = ProviderScope.containerOf(
      tester.element(find.byType(Scaffold).first),
    );
    final sleeps = container.listen(sleepEntriesProvider, (_, _) {});
    addTearDown(sleeps.close);
    saved = () => sleeps.read().value ?? const [];
    for (final entry in before) {
      await tester.runAsync(
        () => container.read(sleepRepositoryProvider)!.save(entry),
      );
    }
    await tester.pumpAndSettle();

    await tester.tap(find.byType(NavigationDestination).at(4));
    await tester.pumpAndSettle();
  }

  Future<void> openForm(WidgetTester tester) async {
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
  }

  Future<void> openEdit(WidgetTester tester, SleepEntry initial) async {
    unawaitedForm(
      showSleepForm(
        tester.element(find.byType(Scaffold).last),
        initial: initial,
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String text) async {
    final target = find.text(text).hitTestable();
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  Finder inForm(Finder finder) =>
      find.descendant(of: find.byType(SleepForm), matching: finder);

  final saveButton = find.byType(FilledButton);
  bool canSave(WidgetTester tester) =>
      tester.widget<FilledButton>(saveButton).enabled;

  Set<SleepKind> chosen(WidgetTester tester) => tester
      .widget<SegmentedButton<SleepKind>>(
        find.byType(SegmentedButton<SleepKind>),
      )
      .selected;

  testWidgets('an awake baby gets a sleep in one tap', (tester) async {
    await startApp(tester);
    await openForm(tester);

    expect(chosen(tester), {SleepKind.sleep});
    expect(find.text('Tanggal tidur'), findsOneWidget);
    expect(find.text('Jam tidur'), findsOneWidget);
    expect(inForm(find.textContaining('Sedang tidur')), findsNothing);

    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.byType(SleepForm), findsNothing);
    expect(find.text('Tidur dimulai 16:23'), findsOneWidget);
    expect(saved(), [_moment(saved().single.id, '16:23', SleepKind.sleep)]);
  });

  testWidgets('a sleeping baby gets the wake, with the web share text', (
    tester,
  ) async {
    await startApp(tester, before: [_moment('nap', '13:00', SleepKind.sleep)]);
    await openForm(tester);

    expect(find.text('Sedang tidur sejak 13:00'), findsOneWidget);
    expect(find.text('3j 23m'), findsOneWidget);
    expect(chosen(tester), {SleepKind.wake});
    expect(find.text('Jam bangun'), findsOneWidget);
    expect(find.text('Catat bangun'), findsOneWidget);
    expect(find.textContaining('Lupa catat bangun'), findsNothing);

    await tester.tap(saveButton);
    await tester.pumpAndSettle();
    expect(find.text('Bangun tercatat 16:23'), findsOneWidget);
    expect(saved().first.kind, SleepKind.wake);

    await tester.tap(find.text('WhatsApp'));
    await tester.pumpAndSettle();
    expect(shared, ['Bangun · 16:23\nDurasi tidur: 3j 23m']);
  });

  testWidgets('a sleep can still be chosen while the baby sleeps', (
    tester,
  ) async {
    await startApp(tester, before: [_moment('nap', '13:00', SleepKind.sleep)]);
    await openForm(tester);

    await tap(tester, 'Tidur');
    expect(find.text('Jam tidur'), findsOneWidget);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(saved().first.kind, SleepKind.sleep);
    await tester.tap(find.text('WhatsApp'));
    await tester.pumpAndSettle();
    expect(shared, ['Tidur · 16:23']);
  });

  testWidgets('after 14 hours the form asks about a forgotten wake', (
    tester,
  ) async {
    await startApp(
      tester,
      before: [_moment('night', '02:23', SleepKind.sleep)],
    );
    await openForm(tester);

    expect(find.text('14j'), findsOneWidget);
    expect(
      find.text(
        'Sudah lebih dari 14 jam. Lupa catat bangun? Pilih Bangun, lalu isi '
        'jamnya.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('one minute short of 14 hours there is no warning', (
    tester,
  ) async {
    await startApp(
      tester,
      before: [_moment('night', '02:24', SleepKind.sleep)],
    );
    await openForm(tester);

    expect(find.text('13j 59m'), findsOneWidget);
    expect(find.textContaining('Lupa catat bangun'), findsNothing);
  });

  testWidgets('a change keeps its id and kind, without the sleep card', (
    tester,
  ) async {
    final nap = _moment('nap', '13:00', SleepKind.sleep);
    await startApp(tester, before: [nap]);
    await openEdit(tester, nap);

    expect(find.text('Ubah tidur'), findsOneWidget);
    expect(inForm(find.textContaining('Sedang tidur')), findsNothing);
    expect(chosen(tester), {SleepKind.sleep});

    await tap(tester, 'Bangun');
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text('Tidur diperbarui'), findsOneWidget);
    expect(saved(), [_moment('nap', '13:00', SleepKind.wake)]);
  });

  testWidgets('a time later than now cannot be saved', (tester) async {
    await startApp(tester);

    await openEdit(tester, _moment('later', '16:25', SleepKind.wake));
    expect(find.text('Waktu tidak boleh melewati jam sekarang.'), findsOne);
    expect(canSave(tester), isFalse);
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    // The fields have no seconds, so the next minute may still be now.
    await openEdit(tester, _moment('next', '16:24', SleepKind.wake));
    expect(find.text('Waktu tidak boleh melewati jam sekarang.'), findsNothing);
    expect(canSave(tester), isTrue);
  });

  testWidgets('speaks English on an English phone', (tester) async {
    await startApp(
      tester,
      phoneLocale: const Locale('en'),
      before: [_moment('nap', '13:00', SleepKind.sleep)],
    );
    await openForm(tester);

    expect(find.text('Log sleep'), findsOneWidget);
    expect(find.text('Woke up'), findsWidgets);
    expect(find.text('Log wake-up'), findsOneWidget);
  });

  testWidgets('meets the touch target and label guidelines', (tester) async {
    final semantics = tester.ensureSemantics();
    await startApp(
      tester,
      before: [_moment('night', '02:00', SleepKind.sleep)],
    );
    await openForm(tester);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    semantics.dispose();
  });

  testWidgets('fits a small phone with 200% text', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await startApp(
      tester,
      isSmallPhone: true,
      before: [_moment('night', '02:00', SleepKind.sleep)],
    );
    await openForm(tester);

    expect(tester.takeException(), isNull);
    expect(tester.getRect(saveButton).bottom, lessThanOrEqualTo(568));
  });
}

/// The form's result is not needed in these tests.
void unawaitedForm(Future<SleepEntry?> form) {}
