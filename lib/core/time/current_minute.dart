import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:nurtory/core/time/clock.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'current_minute.g.dart';

/// Now, without the seconds. Changes every minute, so "5m ago" and "today"
/// stay right on a screen that is left open.
@riverpod
DateTime currentMinute(Ref ref) {
  final now = ref.watch(clockProvider)();
  final minute = DateTime(now.year, now.month, now.day, now.hour, now.minute);

  final timer = Timer(
    const Duration(minutes: 1) - now.difference(minute),
    ref.invalidateSelf,
  );
  ref.onDispose(timer.cancel);

  // Timers stand still while the phone keeps the app in the background.
  final lifecycle = AppLifecycleListener(onResume: ref.invalidateSelf);
  ref.onDispose(lifecycle.dispose);

  return minute;
}
