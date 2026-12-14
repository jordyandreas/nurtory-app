import 'package:nurtory/features/auth/domain/auth_failure.dart';
import 'package:nurtory/features/auth/domain/auth_user.dart';

enum SignUpResult { signedIn, confirmEmail }

abstract interface class AuthRepository {
  /// The signed-in user, read from the phone. Works offline.
  AuthUser? get currentUser;

  /// Emits null when the user signs out or the server ends the session.
  Stream<AuthUser?> get userChanges;

  /// Throws an [AuthFailure].
  Future<void> signIn({required String email, required String password});

  /// Throws an [AuthFailure].
  Future<SignUpResult> signUp({
    required String email,
    required String password,
  });

  /// Signs out on this phone only. Never fails, so it also works offline.
  Future<void> signOut();
}
