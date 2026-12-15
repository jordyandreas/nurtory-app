import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'clock.g.dart';

typedef Clock = DateTime Function();

/// The current time. Tests override it with a fixed time.
@Riverpod(keepAlive: true)
Clock clock(Ref ref) => DateTime.now;
