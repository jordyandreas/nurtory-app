import 'package:nurtory/core/supabase/supabase.dart';
import 'package:nurtory/features/auth/data/supabase_auth_repository.dart';
import 'package:nurtory/features/auth/domain/auth_repository.dart';
import 'package:nurtory/features/auth/domain/auth_user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_providers.g.dart';

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) =>
    SupabaseAuthRepository(ref.watch(supabaseClientProvider).auth);

/// The signed-in user, or null. Available right away, so the first screen is
/// already the right one.
@Riverpod(keepAlive: true)
class CurrentUser extends _$CurrentUser {
  @override
  AuthUser? build() {
    final repository = ref.watch(authRepositoryProvider);
    final subscription = repository.userChanges.listen((user) => state = user);
    ref.onDispose(subscription.cancel);
    return repository.currentUser;
  }
}
