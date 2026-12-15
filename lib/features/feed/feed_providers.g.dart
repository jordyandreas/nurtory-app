// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The signed-in user's feeds, or null when signed out. Another user gets
/// another repository, so a screen can't keep showing the previous account.

@ProviderFor(feedRepository)
final feedRepositoryProvider = FeedRepositoryProvider._();

/// The signed-in user's feeds, or null when signed out. Another user gets
/// another repository, so a screen can't keep showing the previous account.

final class FeedRepositoryProvider
    extends
        $FunctionalProvider<FeedRepository?, FeedRepository?, FeedRepository?>
    with $Provider<FeedRepository?> {
  /// The signed-in user's feeds, or null when signed out. Another user gets
  /// another repository, so a screen can't keep showing the previous account.
  FeedRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'feedRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$feedRepositoryHash();

  @$internal
  @override
  $ProviderElement<FeedRepository?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FeedRepository? create(Ref ref) {
    return feedRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FeedRepository? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FeedRepository?>(value),
    );
  }
}

String _$feedRepositoryHash() => r'57379f460ca1ce9367189c4f16fcce64d469b35d';

/// Newest first. Empty when signed out.

@ProviderFor(feedEntries)
final feedEntriesProvider = FeedEntriesProvider._();

/// Newest first. Empty when signed out.

final class FeedEntriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<FeedEntry>>,
          List<FeedEntry>,
          Stream<List<FeedEntry>>
        >
    with $FutureModifier<List<FeedEntry>>, $StreamProvider<List<FeedEntry>> {
  /// Newest first. Empty when signed out.
  FeedEntriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'feedEntriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$feedEntriesHash();

  @$internal
  @override
  $StreamProviderElement<List<FeedEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<FeedEntry>> create(Ref ref) {
    return feedEntries(ref);
  }
}

String _$feedEntriesHash() => r'e64fa74fb90545edbe157761b5011e0866796535';

/// The feeds of each date, newest first. Dates look like `2026-12-14`.

@ProviderFor(feedsByDate)
final feedsByDateProvider = FeedsByDateProvider._();

/// The feeds of each date, newest first. Dates look like `2026-12-14`.

final class FeedsByDateProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, List<FeedEntry>>>,
          AsyncValue<Map<String, List<FeedEntry>>>,
          AsyncValue<Map<String, List<FeedEntry>>>
        >
    with $Provider<AsyncValue<Map<String, List<FeedEntry>>>> {
  /// The feeds of each date, newest first. Dates look like `2026-12-14`.
  FeedsByDateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'feedsByDateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$feedsByDateHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<Map<String, List<FeedEntry>>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<Map<String, List<FeedEntry>>> create(Ref ref) {
    return feedsByDate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Map<String, List<FeedEntry>>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<AsyncValue<Map<String, List<FeedEntry>>>>(value),
    );
  }
}

String _$feedsByDateHash() => r'3807416fda3d5e57d3443583ead3b0599e66e86a';
