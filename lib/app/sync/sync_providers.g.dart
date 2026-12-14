// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(syncServer)
final syncServerProvider = SyncServerProvider._();

final class SyncServerProvider
    extends $FunctionalProvider<SyncServer, SyncServer, SyncServer>
    with $Provider<SyncServer> {
  SyncServerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncServerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncServerHash();

  @$internal
  @override
  $ProviderElement<SyncServer> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SyncServer create(Ref ref) {
    return syncServer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncServer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncServer>(value),
    );
  }
}

String _$syncServerHash() => r'81c0896050bbddc6effc9c198f0bb17758d85086';

/// Syncs the signed-in account while the app is open, and again each time the
/// user comes back to it. Another account gets another worker.

@ProviderFor(sync)
final syncProvider = SyncProvider._();

/// Syncs the signed-in account while the app is open, and again each time the
/// user comes back to it. Another account gets another worker.

final class SyncProvider extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Syncs the signed-in account while the app is open, and again each time the
  /// user comes back to it. Another account gets another worker.
  SyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return sync(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$syncHash() => r'bd26c2dd15690f260f0a3d61562046d515ce47fd';
