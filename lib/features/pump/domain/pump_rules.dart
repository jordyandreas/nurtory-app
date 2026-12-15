/// Limits for what can be saved, the same as in the web form and the server.
abstract final class PumpRules {
  /// Unlike a bottle, a session that gave nothing can be logged.
  static const minAmountMl = 0;
  static const maxAmountMl = 2000;

  static final _digits = RegExp(r'^\d+$');

  /// The amount in ml, or null when [input] can't be saved.
  static int? parseAmount(String input) {
    final text = input.trim();
    // int.tryParse also accepts signs and hex such as 0x10.
    if (!_digits.hasMatch(text)) return null;
    final value = int.tryParse(text);
    return value != null && value >= minAmountMl && value <= maxAmountMl
        ? value
        : null;
  }
}
