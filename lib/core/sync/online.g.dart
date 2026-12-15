// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'online.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the phone has a network, each time that changes.
///
/// Having one doesn't promise that the server can be reached, for example
/// behind a Wi-Fi sign-in page. It only says when trying again is worth it.

@ProviderFor(online)
final onlineProvider = OnlineProvider._();

/// Whether the phone has a network, each time that changes.
///
/// Having one doesn't promise that the server can be reached, for example
/// behind a Wi-Fi sign-in page. It only says when trying again is worth it.

final class OnlineProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  /// Whether the phone has a network, each time that changes.
  ///
  /// Having one doesn't promise that the server can be reached, for example
  /// behind a Wi-Fi sign-in page. It only says when trying again is worth it.
  OnlineProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'onlineProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$onlineHash();

  @$internal
  @override
  $StreamProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<bool> create(Ref ref) {
    return online(ref);
  }
}

String _$onlineHash() => r'e5b6f2af8f95d906c1c322317635d6df33865150';
