import 'package:flutter/widgets.dart';

extension LargeText on BuildContext {
  /// Whether text is so large that things next to each other would be cut
  /// off, and belong below each other instead.
  bool get isLargeText => MediaQuery.textScalerOf(this).scale(1) > 1.3;
}
