import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/features/auth/domain/credentials.dart';

void main() {
  test('accepts an email with an @ and a domain', () {
    expect(Credentials.isValidEmail('a@b.co'), isTrue);
    expect(Credentials.isValidEmail('  a@b.co '), isTrue);
    expect(Credentials.isValidEmail(''), isFalse);
    expect(Credentials.isValidEmail('a@b'), isFalse);
    expect(Credentials.isValidEmail('a b@c.co'), isFalse);
  });

  test('a password needs at least 6 characters', () {
    expect(Credentials.isValidPassword('12345'), isFalse);
    expect(Credentials.isValidPassword('123456'), isTrue);
  });
}
