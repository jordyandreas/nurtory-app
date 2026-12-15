import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/core/widgets/log_cards.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/feed/domain/feed_repository.dart';
import 'package:nurtory/features/feed/feed_providers.dart';
import 'package:nurtory/features/feed/presentation/feed_form.dart';

import '../../helpers/find_log.dart';
import '../../helpers/pump_app.dart';

void main() {
  setUp(resetPreferences);

  Future<void> openForm(
    WidgetTester tester, {
    bool isSmallPhone = false,
    Locale phoneLocale = const Locale('id'),
    FeedRepository? repository,
  }) async {
    if (!isSmallPhone) useTallPhone(tester);
    await pumpApp(
      tester,
      phoneLocale: phoneLocale,
      clock: () => DateTime(2026, 12, 14, 16, 23),
      overrides: [
        if (repository != null)
          feedRepositoryProvider.overrideWithValue(repository),
      ],
    );
    await tester.tap(find.byType(NavigationDestination).at(1));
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

  testWidgets('a bottle takes two taps and shows up in the list', (
    tester,
  ) async {
    await openForm(tester);
    expect(canSave(tester), isFalse);

    await tap(tester, '90 ml');
    await save(tester);

    expect(find.byType(FeedForm), findsNothing);
    expect(find.text('Susu tercatat'), findsOneWidget);
    expect(findLog('ASI botol', '90 ml'), findsOneWidget);
    expect(find.widgetWithText(LogCard, '16:23'), findsOneWidget);
    // The message leaves the button free for the next feed.
    expect(find.byType(FloatingActionButton).hitTestable(), findsOneWidget);
  });

  testWidgets('formula with a typed amount', (tester) async {
    await openForm(tester);

    await tap(tester, 'Sufor');
    await tester.enterText(find.byType(TextField), '75');
    await tester.pump();
    await save(tester);

    expect(findLog('Sufor', '75 ml'), findsOneWidget);
  });

  testWidgets('nursing asks for a side and minutes instead', (tester) async {
    await openForm(tester);

    await tap(tester, 'Menyusui');
    expect(find.text('90 ml'), findsNothing);
    expect(canSave(tester), isFalse);
    await tap(tester, 'Kanan');
    await tap(tester, '15m');
    await save(tester);

    expect(findLog('Menyusui', 'Kanan · 15 menit'), findsOneWidget);
  });

  testWidgets('switching the kind keeps what was typed', (tester) async {
    await openForm(tester);
    await tester.enterText(find.byType(TextField), '75');

    await tap(tester, 'Menyusui');
    expect(canSave(tester), isFalse);
    await tap(tester, 'Sufor');

    expect(find.text('75'), findsOneWidget);
    expect(canSave(tester), isTrue);
  });

  testWidgets('only saves amounts the server accepts', (tester) async {
    await openForm(tester);

    for (final (text, allowed) in [
      ('0', false),
      ('1', true),
      ('2000', true),
      ('2001', false),
      ('', false),
    ]) {
      await tester.enterText(find.byType(TextField), text);
      await tester.pump();
      expect(canSave(tester), allowed, reason: text);
    }

    // Anything but digits can't be typed at all.
    await tester.enterText(find.byType(TextField), '-9.5');
    await tester.pump();
    expect(find.text('95'), findsOneWidget);
  });

  testWidgets('the date and time can be changed', (tester) async {
    await openForm(tester, phoneLocale: const Locale('en'));
    await tap(tester, '90 ml');

    await tap(tester, 'Dec 14, 2026');
    await tap(tester, '12');
    await tap(tester, 'OK');
    expect(find.text('Dec 12, 2026'), findsOneWidget);
    // Changing the date leaves the time alone.
    expect(find.text('4:23 PM'), findsOneWidget);

    await tap(tester, '4:23 PM');
    await tap(tester, 'AM');
    await tap(tester, 'OK');
    await save(tester);

    // The screen moves to the day of the new feed.
    expect(find.text('Saturday, December 12, 2026'), findsOneWidget);
    expect(find.widgetWithText(LogCard, '4:23 AM'), findsOneWidget);
  });

  testWidgets('a day in the future can not be picked', (tester) async {
    await openForm(tester, phoneLocale: const Locale('en'));

    await tap(tester, 'Dec 14, 2026');
    await tap(tester, '15');
    await tap(tester, 'OK');

    expect(find.text('Dec 14, 2026'), findsOneWidget);
  });

  testWidgets('closing the form saves nothing', (tester) async {
    await openForm(tester);
    await tap(tester, '90 ml');

    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    expect(find.byType(FeedForm), findsNothing);
    expect(find.text('Belum ada catatan susu.'), findsOneWidget);
    expect(find.text('Susu tercatat'), findsNothing);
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
    expect(find.byType(FeedForm), findsNothing);
    expect(find.text('Susu tercatat'), findsOneWidget);
  });

  testWidgets('meets the touch target and label guidelines', (tester) async {
    final semantics = tester.ensureSemantics();
    await openForm(tester);
    await tap(tester, 'Menyusui');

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

    // Side by side, the date and time would be cut off.
    expect(
      tester.getTopLeft(find.text('Jam')).dy,
      greaterThan(tester.getBottomLeft(find.text('14 Des 2026')).dy),
    );
    // The save button stays above the keyboard.
    expect(tester.getRect(saveButton).bottom, lessThanOrEqualTo(568 - 216));
  });
}

class _BrokenRepository implements FeedRepository {
  bool isBroken = true;

  @override
  Future<void> save(FeedEntry entry) async {
    if (isBroken) throw Exception('disk full');
  }

  @override
  Future<void> delete(String id) async {}

  @override
  Stream<List<FeedEntry>> watchAll() => Stream.value(const []);
}
