import 'dart:math';

import 'package:meta/meta.dart';
import 'package:nurtory/core/logs/log_time.dart';

/// The gaps between logs that follow each other, including overnight gaps.
@immutable
class SessionIntervals {
  const new({
    required this.average,
    required this.shortest,
    required this.longest,
  });

  final Duration average;
  final Duration shortest;
  final Duration longest;

  /// Null with fewer than two logs, because there is no gap yet.
  static SessionIntervals? between(Iterable<LogTime> times) {
    final sorted = times.toList()..sort();
    if (sorted.length < 2) return null;

    final gaps = [
      for (var i = 1; i < sorted.length; i++)
        sorted[i].toDateTime().difference(sorted[i - 1].toDateTime()).inMinutes,
    ];
    final total = gaps.reduce((a, b) => a + b);
    return SessionIntervals(
      average: Duration(minutes: (total / gaps.length).round()),
      shortest: Duration(minutes: gaps.reduce(min)),
      longest: Duration(minutes: gaps.reduce(max)),
    );
  }
}
