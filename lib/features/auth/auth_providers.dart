import 'package:nurtory/core/database/app_database.dart';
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

  /// Signs out and removes the account's logs from this phone.
  ///
  /// Only for a user who chose to sign out. When the server ends the session
  /// the logs stay, because some may not have been sent yet.
  Future<void> signOut() async {
    final userId = state?.id;
    final database = ref.read(appDatabaseProvider);
    await ref.read(authRepositoryProvider).signOut();
    if (userId != null) await database.deleteUserData(userId);
  }
}
