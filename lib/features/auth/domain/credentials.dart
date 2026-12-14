/// The same rules as the web app.
abstract final class Credentials {
  static const minPasswordLength = 6;

  static final _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  static bool isValidEmail(String value) => _email.hasMatch(value.trim());

  static bool isValidPassword(String value) =>
      value.length >= minPasswordLength;
}
