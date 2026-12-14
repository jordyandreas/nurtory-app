/// Amount shortcuts in ml, shared by bottle feeds and pumping.
abstract final class BottlePresets {
  static const defaults = [30, 45, 50, 60, 70, 90, 120, 180, 240];
  static const minMl = 1;
  static const maxMl = 2000;
  static const maxCount = 20;

  /// Cleans up saved presets: unique, sorted, and in range. Falls back to
  /// [defaults] when nothing usable is left.
  static List<int> normalize(Iterable<num>? saved) {
    final valid = {
      for (final value in saved ?? const <num>[])
        if (value.isFinite)
          if (value.round() case final ml when ml >= minMl && ml <= maxMl) ml,
    }.toList()..sort();
    return valid.isEmpty ? defaults : valid.take(maxCount).toList();
  }
}
