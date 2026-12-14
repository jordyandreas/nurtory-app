import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'preferences.g.dart';

/// Loaded in `main` before the first frame, so reading a preference is
/// synchronous and the app never flashes in the wrong language.
@Riverpod(keepAlive: true)
SharedPreferencesWithCache preferences(Ref ref) =>
    throw UnimplementedError('Override preferencesProvider at startup');

Future<SharedPreferencesWithCache> loadPreferences() =>
    SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(),
    );
