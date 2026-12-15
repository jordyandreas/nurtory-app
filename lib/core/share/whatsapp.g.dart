// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'whatsapp.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(shareOnWhatsApp)
final shareOnWhatsAppProvider = ShareOnWhatsAppProvider._();

final class ShareOnWhatsAppProvider
    extends
        $FunctionalProvider<ShareOnWhatsApp, ShareOnWhatsApp, ShareOnWhatsApp>
    with $Provider<ShareOnWhatsApp> {
  ShareOnWhatsAppProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shareOnWhatsAppProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shareOnWhatsAppHash();

  @$internal
  @override
  $ProviderElement<ShareOnWhatsApp> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ShareOnWhatsApp create(Ref ref) {
    return shareOnWhatsApp(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ShareOnWhatsApp value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ShareOnWhatsApp>(value),
    );
  }
}

String _$shareOnWhatsAppHash() => r'6f7d76f07388bd61e0d09a58799160e494a412bd';
