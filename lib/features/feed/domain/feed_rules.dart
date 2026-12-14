/// Limits for what can be saved, the same as in the web form.
abstract final class FeedRules {
  static const minAmountMl = 1;
  static const maxAmountMl = 2000;
  static const minMinutes = 1;
  static const maxMinutes = 240;

  static const minutePresets = [5, 10, 15, 20, 30, 45];

  /// The amount in ml, or null when [input] can't be saved.
  static int? parseAmount(String input) =>
      _parse(input, minAmountMl, maxAmountMl);

  /// The nursing time in minutes, or null when [input] can't be saved.
  static int? parseMinutes(String input) =>
      _parse(input, minMinutes, maxMinutes);

  static final _digits = RegExp(r'^\d+$');

  static int? _parse(String input, int min, int max) {
    final text = input.trim();
    // int.tryParse also accepts signs and hex such as 0x10.
    if (!_digits.hasMatch(text)) return null;
    final value = int.tryParse(text);
    return value != null && value >= min && value <= max ? value : null;
  }
}
