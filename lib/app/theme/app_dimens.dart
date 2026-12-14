/// Spacing in steps of 4, as set in docs/DESIGN.md.
abstract final class Gap {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
}

abstract final class Corner {
  /// Inputs. Half their height, so the ends are round like the buttons.
  static const double control = 28;
  static const double message = 16;
  static const double card = 24;
  static const double sheet = 28;
}

/// Smallest comfortable touch target.
const double minTouchTarget = 48;
