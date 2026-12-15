// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_minute.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Now, without the seconds. Changes every minute, so "5m ago" and "today"
/// stay right on a screen that is left open.

@ProviderFor(currentMinute)
final currentMinuteProvider = CurrentMinuteProvider._();

/// Now, without the seconds. Changes every minute, so "5m ago" and "today"
/// stay right on a screen that is left open.

final class CurrentMinuteProvider
    extends $FunctionalProvider<DateTime, DateTime, DateTime>
    with $Provider<DateTime> {
  /// Now, without the seconds. Changes every minute, so "5m ago" and "today"
  /// stay right on a screen that is left open.
  CurrentMinuteProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentMinuteProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentMinuteHash();

  @$internal
  @override
  $ProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DateTime create(Ref ref) {
    return currentMinute(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$currentMinuteHash() => r'dc3eda35d1dea4dee9190cb83ed10b4e3a1bc157';
