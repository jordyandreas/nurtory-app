// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pump_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The signed-in user's sessions, or null when signed out. Another user gets
/// another repository, so a screen can't keep showing the previous account.

@ProviderFor(pumpRepository)
final pumpRepositoryProvider = PumpRepositoryProvider._();

/// The signed-in user's sessions, or null when signed out. Another user gets
/// another repository, so a screen can't keep showing the previous account.

final class PumpRepositoryProvider
    extends
        $FunctionalProvider<PumpRepository?, PumpRepository?, PumpRepository?>
    with $Provider<PumpRepository?> {
  /// The signed-in user's sessions, or null when signed out. Another user gets
  /// another repository, so a screen can't keep showing the previous account.
  PumpRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pumpRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pumpRepositoryHash();

  @$internal
  @override
  $ProviderElement<PumpRepository?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PumpRepository? create(Ref ref) {
    return pumpRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PumpRepository? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PumpRepository?>(value),
    );
  }
}

String _$pumpRepositoryHash() => r'c0878f0ac8693b1716285498321b7f229b6fef14';

/// Newest first. Empty when signed out.

@ProviderFor(pumpEntries)
final pumpEntriesProvider = PumpEntriesProvider._();

/// Newest first. Empty when signed out.

final class PumpEntriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PumpEntry>>,
          List<PumpEntry>,
          Stream<List<PumpEntry>>
        >
    with $FutureModifier<List<PumpEntry>>, $StreamProvider<List<PumpEntry>> {
  /// Newest first. Empty when signed out.
  PumpEntriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pumpEntriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pumpEntriesHash();

  @$internal
  @override
  $StreamProviderElement<List<PumpEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<PumpEntry>> create(Ref ref) {
    return pumpEntries(ref);
  }
}

String _$pumpEntriesHash() => r'2baad951cc393a9d5a6a5a3b665cd4a11eacae14';

/// The sessions of each date, newest first. Dates look like `2026-12-14`.

@ProviderFor(pumpsByDate)
final pumpsByDateProvider = PumpsByDateProvider._();

/// The sessions of each date, newest first. Dates look like `2026-12-14`.

final class PumpsByDateProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, List<PumpEntry>>>,
          AsyncValue<Map<String, List<PumpEntry>>>,
          AsyncValue<Map<String, List<PumpEntry>>>
        >
    with $Provider<AsyncValue<Map<String, List<PumpEntry>>>> {
  /// The sessions of each date, newest first. Dates look like `2026-12-14`.
  PumpsByDateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pumpsByDateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pumpsByDateHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<Map<String, List<PumpEntry>>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<Map<String, List<PumpEntry>>> create(Ref ref) {
    return pumpsByDate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Map<String, List<PumpEntry>>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<AsyncValue<Map<String, List<PumpEntry>>>>(value),
    );
  }
}

String _$pumpsByDateHash() => r'8266eeece248c4abc2ba4abdb8ef5a0d18887f94';
