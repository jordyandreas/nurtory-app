import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'online.g.dart';

/// Whether the phone has a network, each time that changes.
///
/// Having one doesn't promise that the server can be reached, for example
/// behind a Wi-Fi sign-in page. It only says when trying again is worth it.
@Riverpod(keepAlive: true)
Stream<bool> online(Ref ref) => Connectivity().onConnectivityChanged
    .map((results) => results.any((result) => result != .none))
    .distinct();
