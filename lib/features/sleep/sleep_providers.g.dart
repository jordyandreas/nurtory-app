// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sleep_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The signed-in user's moments, or null when signed out. Another user gets
/// another repository, so a screen can't keep showing the previous account.

@ProviderFor(sleepRepository)
final sleepRepositoryProvider = SleepRepositoryProvider._();

/// The signed-in user's moments, or null when signed out. Another user gets
/// another repository, so a screen can't keep showing the previous account.

final class SleepRepositoryProvider
    extends
        $FunctionalProvider<
          SleepRepository?,
          SleepRepository?,
          SleepRepository?
        >
    with $Provider<SleepRepository?> {
  /// The signed-in user's moments, or null when signed out. Another user gets
  /// another repository, so a screen can't keep showing the previous account.
  SleepRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sleepRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sleepRepositoryHash();

  @$internal
  @override
  $ProviderElement<SleepRepository?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SleepRepository? create(Ref ref) {
    return sleepRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SleepRepository? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SleepRepository?>(value),
    );
  }
}

String _$sleepRepositoryHash() => r'a418664db953c08c134c34f7f686fdc703062db6';

/// Newest first. Empty when signed out.

@ProviderFor(sleepEntries)
final sleepEntriesProvider = SleepEntriesProvider._();

/// Newest first. Empty when signed out.

final class SleepEntriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SleepEntry>>,
          List<SleepEntry>,
          Stream<List<SleepEntry>>
        >
    with $FutureModifier<List<SleepEntry>>, $StreamProvider<List<SleepEntry>> {
  /// Newest first. Empty when signed out.
  SleepEntriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sleepEntriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sleepEntriesHash();

  @$internal
  @override
  $StreamProviderElement<List<SleepEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<SleepEntry>> create(Ref ref) {
    return sleepEntries(ref);
  }
}

String _$sleepEntriesHash() => r'419cc695d393ad9d46a7090fe03fd13b33a855a5';

/// The moments of each date, newest first. Dates look like `2026-12-14`.

@ProviderFor(sleepsByDate)
final sleepsByDateProvider = SleepsByDateProvider._();

/// The moments of each date, newest first. Dates look like `2026-12-14`.

final class SleepsByDateProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, List<SleepEntry>>>,
          AsyncValue<Map<String, List<SleepEntry>>>,
          AsyncValue<Map<String, List<SleepEntry>>>
        >
    with $Provider<AsyncValue<Map<String, List<SleepEntry>>>> {
  /// The moments of each date, newest first. Dates look like `2026-12-14`.
  SleepsByDateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sleepsByDateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sleepsByDateHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<Map<String, List<SleepEntry>>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<Map<String, List<SleepEntry>>> create(Ref ref) {
    return sleepsByDate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Map<String, List<SleepEntry>>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<AsyncValue<Map<String, List<SleepEntry>>>>(value),
    );
  }
}

String _$sleepsByDateHash() => r'2c64fe1b0b85c8bf4467ab7cf5f874b8d17495cd';
