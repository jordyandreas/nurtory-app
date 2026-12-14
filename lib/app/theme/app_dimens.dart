/// Spacing in steps of 4, as set in docs/DESIGN.md.
abstract final class Gap {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
}

abstract final class Corner {
  /// Buttons and inputs.
  static const double control = 12;
  static const double card = 16;
  static const double sheet = 24;
}

/// Smallest comfortable touch target.
const double minTouchTarget = 48;
