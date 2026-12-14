import 'dart:convert';

/// The server's answer to a successful login, for tests that run the real
/// Supabase client against a fake server.
Map<String, Object> fakeSession({
  String userId = 'user-1',
  Duration expiresIn = const Duration(hours: 1),
}) => {
  'access_token': _fakeToken(userId, expiresIn),
  'token_type': 'bearer',
  'expires_in': expiresIn.inSeconds,
  'refresh_token': 'refresh',
  'user': fakeUser(userId),
};

Map<String, Object> fakeUser([String userId = 'user-1']) => {
  'id': userId,
  'aud': 'authenticated',
  'email': 'sample@example.com',
  'created_at': '2026-01-01T00:00:00Z',
  'app_metadata': <String, Object>{},
  'user_metadata': <String, Object>{},
};

String _fakeToken(String userId, Duration expiresIn) {
  String part(Object value) =>
      base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
  final expiry = DateTime.now().add(expiresIn);
  return [
    part({'alg': 'HS256', 'typ': 'JWT'}),
    part({'sub': userId, 'exp': expiry.millisecondsSinceEpoch ~/ 1000}),
    'c2lnbmF0dXJl',
  ].join('.');
}
