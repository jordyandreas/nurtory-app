import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'supabase.g.dart';

const _url = String.fromEnvironment('SUPABASE_URL');
const _anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

/// Restores the saved session, without waiting for the network.
Future<void> initializeSupabase() async {
  if (_url.isEmpty || _anonKey.isEmpty) {
    throw StateError(
      'Supabase is not configured. '
      'Run with --dart-define-from-file=env/dev.json',
    );
  }
  await Supabase.initialize(
    url: _url,
    publishableKey: _anonKey,
    // The app has no sign-in links, so it should not accept any.
    authOptions: const FlutterAuthClientOptions(detectSessionInUri: false),
  );
}

@Riverpod(keepAlive: true)
SupabaseClient supabaseClient(Ref ref) => Supabase.instance.client;
