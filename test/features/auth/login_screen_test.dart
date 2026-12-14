import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/features/auth/domain/auth_failure.dart';
import 'package:nurtory/features/auth/domain/auth_repository.dart';
import 'package:nurtory/features/auth/presentation/login_screen.dart';
import 'package:nurtory/features/home/presentation/home_screen.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/pump_app.dart';

void main() {
  late FakeAuthRepository auth;

  setUp(() {
    resetPreferences();
    auth = FakeAuthRepository();
  });

  Future<void> fill(
    WidgetTester tester, {
    String email = 'sample@example.com',
    String password = 'secret1',
  }) async {
    await tester.enterText(find.byType(TextFormField).first, email);
    await tester.enterText(find.byType(TextFormField).last, password);
  }

  Future<void> submit(WidgetTester tester) async {
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
  }

  testWidgets('a saved session opens the app directly', (tester) async {
    await pumpApp(tester, auth: FakeAuthRepository(currentUser: testUser));

    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('signs in, then signs out again', (tester) async {
    await pumpApp(tester, auth: auth);
    expect(find.byType(LoginScreen), findsOneWidget);

    await fill(tester);
    await submit(tester);
    expect(find.byType(HomeScreen), findsOneWidget);

    await tester.tap(find.byTooltip('Akun'));
    await tester.pumpAndSettle();
    expect(find.text('sample@example.com'), findsOneWidget);
    await tester.tap(find.text('Keluar'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('a session ended by the server shows the login screen', (
    tester,
  ) async {
    await pumpApp(tester, auth: auth..currentUser = testUser);

    auth.setUser(null);
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('checks the fields before calling the server', (tester) async {
    await pumpApp(tester, auth: auth);

    await fill(tester, email: 'sample', password: '123');
    await submit(tester);

    expect(find.text('Masukkan email yang valid.'), findsOneWidget);
    expect(find.text('Minimal 6 karakter.'), findsOneWidget);
    expect(auth.requests, 0);
  });

  testWidgets('explains a failure and keeps what was typed', (tester) async {
    auth.failure = AuthFailure.invalidCredentials;
    await pumpApp(tester, auth: auth);

    await fill(tester);
    await submit(tester);

    expect(find.text('Email atau kata sandi salah.'), findsOneWidget);
    expect(find.text('sample@example.com'), findsOneWidget);
  });

  testWidgets('a second tap does not send a second request', (tester) async {
    auth.pending = Completer();
    await pumpApp(tester, auth: auth);
    await fill(tester);

    await tester.tap(find.byType(FilledButton));
    await tester.pump();
    await tester.tap(find.byType(FilledButton));
    await tester.pump();
    expect(auth.requests, 1);

    auth.pending!.complete();
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('signing up can ask to check the email', (tester) async {
    auth.signUpResult = SignUpResult.confirmEmail;
    await pumpApp(tester, auth: auth);

    await tester.tap(find.text('Daftar'));
    await tester.pumpAndSettle();
    await fill(tester);
    await submit(tester);

    expect(find.text('Cek email untuk mengaktifkan akun.'), findsOneWidget);
    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('meets the touch target and label guidelines', (tester) async {
    await pumpApp(tester, auth: auth);

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('fits a small phone at 200% text size', (tester) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await pumpApp(tester, auth: auth);

    expect(tester.takeException(), isNull);
  });
}
