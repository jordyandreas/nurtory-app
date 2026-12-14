import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nurtory/core/sync/supabase_sync_server.dart';
import 'package:nurtory/core/sync/sync_server.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helpers/fake_session.dart';

/// Runs the real Supabase client against a fake server.
void main() {
  late Future<http.Response> Function(http.Request) answer;
  late List<http.Request> requests;
  late SupabaseClient client;
  late SupabaseSyncServer server;

  http.Response json(http.Request request, Object body, [int status = 200]) =>
      http.Response(
        jsonEncode(body),
        status,
        headers: {'content-type': 'application/json'},
        request: request,
      );

  Future<void> signIn({Duration expiresIn = const Duration(hours: 1)}) async {
    answer = (request) async =>
        json(request, fakeSession(expiresIn: expiresIn));
    await client.auth.signInWithPassword(
      email: 'sample@example.com',
      password: 'secret1',
    );
    requests.clear();
  }

  setUp(() async {
    requests = [];
    client = SupabaseClient(
      'http://fake.test',
      'anon-key',
      authOptions: const AuthClientOptions(
        autoRefreshToken: false,
        authFlowType: AuthFlowType.implicit,
      ),
      httpClient: MockClient((request) {
        requests.add(request);
        return answer(request);
      }),
    );
    addTearDown(client.dispose);
    server = SupabaseSyncServer(client);
    await signIn();
  });

  const row = {'id': 'a', 'user_id': 'user-1', 'amount_ml': 90};

  Future<void> save() => server.save('feed_logs', row);
  Future<void> delete() =>
      server.delete('feed_logs', userId: 'user-1', id: 'a');

  test('saves with an upsert, so sending twice is safe', () async {
    answer = (request) async => json(request, [
      {'id': 'a'},
    ], 201);

    await save();

    final request = requests.single;
    expect(request.method, 'POST');
    expect(request.url.path, '/rest/v1/feed_logs');
    expect(request.headers['Prefer'], contains('resolution=merge-duplicates'));
    expect(jsonDecode(request.body), row);
  });

  test("deletes only the user's own row", () async {
    answer = (request) async => json(request, <Object>[]);

    await delete();

    final request = requests.single;
    expect(request.method, 'DELETE');
    expect(request.url.queryParameters['user_id'], 'eq.user-1');
    expect(request.url.queryParameters['id'], 'eq.a');
  });

  group('fetching', () {
    Future<List<Map<String, Object?>>> fetch({String? afterId}) =>
        server.fetchPage('feed_logs', userId: 'user-1', afterId: afterId);

    test('asks for the rows after an id, in the order of the ids', () async {
      answer = (request) async => json(request, [row]);

      expect(await fetch(), [row]);
      expect(await fetch(afterId: 'a'), [row]);

      final [first, second] = [for (final r in requests) r.url.queryParameters];
      expect(requests.map((r) => r.method), everyElement('GET'));
      expect(first['user_id'], 'eq.user-1');
      expect(first['order'], startsWith('id.asc'));
      expect(first['limit'], '1000');
      expect(first, isNot(contains('id')));
      expect(second['id'], 'gt.a');
    });

    test('does not trust an empty answer after signing out', () async {
      answer = (request) async {
        if (request.url.path.contains('/auth/')) {
          return json(request, <String, Object>{});
        }
        await client.auth.signOut();
        return json(request, <Object>[]);
      };

      await expectLater(fetch(), throwsA(isA<SessionEnded>()));
    });
  });

  test('a save that returns no row is a refusal', () async {
    answer = (request) async => json(request, <Object>[]);

    await expectLater(save(), throwsA(isA<ChangeRejected>()));
  });

  group('without the right session nothing is sent', () {
    test('when signed out', () async {
      answer = (request) async => json(request, <String, Object>{});
      await client.auth.signOut();
      requests.clear();

      await expectLater(save(), throwsA(isA<SessionEnded>()));
      await expectLater(delete(), throwsA(isA<SessionEnded>()));
      expect(requests, isEmpty);
    });

    test('when another account is signed in', () async {
      await expectLater(
        server.save('feed_logs', {...row, 'user_id': 'user-2'}),
        throwsA(isA<SessionEnded>()),
      );
      expect(requests, isEmpty);
    });
  });

  group('an expired token', () {
    setUp(() => signIn(expiresIn: const Duration(seconds: -60)));

    test('is tried again later when offline', () async {
      answer = (_) async => throw const SocketException('offline');

      await expectLater(save(), throwsA(isA<ServerUnavailable>()));
      expect(requests.map((r) => r.url.path), everyElement(contains('/auth/')));
    });

    test('ends the session when the server refuses to renew it', () async {
      answer = (request) async => json(request, {
        'code': 'refresh_token_not_found',
        'message': 'Invalid Refresh Token',
      }, 400);

      await expectLater(save(), throwsA(isA<SessionEnded>()));
    });
  });

  test('no connection means try again later', () async {
    for (final error in [
      http.ClientException('offline'),
      const HandshakeException(),
    ]) {
      answer = (_) async => throw error;

      await expectLater(save(), throwsA(isA<ServerUnavailable>()));
      await expectLater(delete(), throwsA(isA<ServerUnavailable>()));
    }
  });

  test('a page that is not from the database means try again later', () async {
    for (final status in [200, 404, 502, 503]) {
      answer = (request) async => http.Response(
        '<html>Sign in to the Wi-Fi</html>',
        status,
        request: request,
      );
      await expectLater(save(), throwsA(isA<ServerUnavailable>()));
      await expectLater(delete(), throwsA(isA<ServerUnavailable>()));
    }
  });

  for (final (code, status, matcher) in [
    ('23514', 400, isA<ChangeRejected>()), // check constraint
    ('22P02', 400, isA<ChangeRejected>()), // not a uuid
    ('42501', 403, isA<ChangeRejected>()), // row level security
    ('PGRST301', 401, isA<SessionEnded>()), // invalid token
    ('PGRST303', 401, isA<SessionEnded>()), // expired token
    ('PGRST002', 503, isA<ServerUnavailable>()), // no database connection
    ('57014', 500, isA<ServerUnavailable>()), // statement timeout
    ('40001', 500, isA<ServerUnavailable>()), // conflict with a transaction
    ('53300', 500, isA<ServerUnavailable>()), // too many connections
  ]) {
    test('understands database error $code', () async {
      answer = (request) async =>
          json(request, {'code': code, 'message': 'message'}, status);

      await expectLater(save(), throwsA(matcher));
    });
  }
}
