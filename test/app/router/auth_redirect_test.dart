import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/app/router/app_router.dart';

void main() {
  String? redirect(String location, {required bool signedIn}) =>
      authRedirect(signedIn: signedIn, uri: Uri.parse(location));

  test('signed out people only see the login screen', () {
    expect(redirect('/', signedIn: false), '/login');
    expect(redirect('/login', signedIn: false), isNull);
  });

  test('login returns to the page that was asked for', () {
    final login = redirect('/sleep?day=2026-01-15', signedIn: false)!;

    expect(redirect(login, signedIn: false), isNull);
    expect(redirect(login, signedIn: true), '/sleep?day=2026-01-15');
  });

  test('signed in people skip the login screen', () {
    expect(redirect('/login', signedIn: true), '/');
    expect(redirect('/feed', signedIn: true), isNull);
  });
}
