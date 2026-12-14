import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nurtory/features/auth/data/supabase_auth_repository.dart';
import 'package:nurtory/features/auth/domain/auth_failure.dart';
import 'package:nurtory/features/auth/domain/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Runs the real Supabase client against a fake server.
void main() {
  late Future<http.Response> Function(http.Request) server;
  late List<http.Request> requests;
  late SupabaseAuthRepository repository;

  http.Response json(Object body, [int status = 200]) => http.Response(
    jsonEncode(body),
    status,
    headers: {'content-type': 'application/json'},
  );

  String fakeToken() {
    String part(Object value) =>
        base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
    final expiry = DateTime.now().add(const Duration(hours: 1));
    return [
      part({'alg': 'HS256', 'typ': 'JWT'}),
      part({'sub': 'user-1', 'exp': expiry.millisecondsSinceEpoch ~/ 1000}),
      'c2lnbmF0dXJl',
    ].join('.');
  }

  final user = {
    'id': 'user-1',
    'aud': 'authenticated',
    'email': 'sample@example.com',
    'created_at': '2026-01-01T00:00:00Z',
    'app_metadata': <String, Object>{},
    'user_metadata': <String, Object>{},
  };

  Map<String, Object> session() => {
    'access_token': fakeToken(),
    'token_type': 'bearer',
    'expires_in': 3600,
    'refresh_token': 'refresh',
    'user': user,
  };

  setUp(() {
    requests = [];
    final auth = GoTrueClient(
      url: 'http://fake.test/auth/v1',
      autoRefreshToken: false,
      flowType: AuthFlowType.implicit,
      httpClient: MockClient((request) {
        requests.add(request);
        return server(request);
      }),
    );
    addTearDown(auth.dispose);
    repository = SupabaseAuthRepository(auth);
  });

  Future<void> signIn() =>
      repository.signIn(email: 'sample@example.com', password: 'secret1');

  Future<SignUpResult> signUp() =>
      repository.signUp(email: 'sample@example.com', password: 'secret1');

  test('signing in gives the current user', () async {
    server = (_) async => json(session());

    await signIn();

    expect(repository.currentUser?.id, 'user-1');
    expect(repository.currentUser?.email, 'sample@example.com');
  });

  test('signing up signs in when no confirmation is needed', () async {
    server = (_) async => json(session());

    expect(await signUp(), SignUpResult.signedIn);
    expect(repository.currentUser, isNotNull);
  });

  test('signing up can ask to confirm the email first', () async {
    server = (_) async => json(user);

    expect(await signUp(), SignUpResult.confirmEmail);
    expect(repository.currentUser, isNull);
  });

  for (final (status, code, failure) in const [
    (400, 'invalid_credentials', AuthFailure.invalidCredentials),
    (400, 'email_not_confirmed', AuthFailure.emailNotConfirmed),
    (422, 'user_already_exists', AuthFailure.emailTaken),
    (400, 'email_address_invalid', AuthFailure.invalidEmail),
    (422, 'weak_password', AuthFailure.weakPassword),
    (429, 'over_request_rate_limit', AuthFailure.tooManyAttempts),
    (400, 'something_new', AuthFailure.unknown),
    (503, 'unexpected_failure', AuthFailure.network),
  ]) {
    test('explains $code as ${failure.name}', () async {
      server = (_) async =>
          json({'code': code, 'error_code': code, 'msg': 'message'}, status);

      await expectLater(signIn(), throwsA(failure));
    });
  }

  test('explains a lost connection as a network problem', () async {
    server = (_) => throw http.ClientException('offline');

    await expectLater(signIn(), throwsA(AuthFailure.network));
  });

  test('signs out on this phone only', () async {
    server = (_) async => json(session());
    await signIn();

    await repository.signOut();

    expect(repository.currentUser, isNull);
    expect(requests.last.url.path, endsWith('/logout'));
    expect(requests.last.url.queryParameters['scope'], 'local');
  });

  test('signs out while offline', () async {
    server = (_) async => json(session());
    await signIn();
    server = (_) => throw http.ClientException('offline');

    await repository.signOut();

    expect(repository.currentUser, isNull);
  });
}
