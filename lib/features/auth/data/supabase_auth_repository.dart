import 'dart:async';

import 'package:nurtory/features/auth/domain/auth_failure.dart';
import 'package:nurtory/features/auth/domain/auth_repository.dart';
import 'package:nurtory/features/auth/domain/auth_user.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthUser;

class SupabaseAuthRepository implements AuthRepository {
  const new(this._auth);

  static const _timeout = Duration(seconds: 20);

  final GoTrueClient _auth;

  @override
  AuthUser? get currentUser => _toUser(_auth.currentSession);

  @override
  Stream<AuthUser?> get userChanges => _auth.onAuthStateChange
      .map((state) => _toUser(state.session))
      // A token refresh that fails offline arrives here as an error. The
      // session is still there, so the user stays signed in.
      .handleError((_) {});

  @override
  Future<void> signIn({required String email, required String password}) =>
      _guard(() => _auth.signInWithPassword(email: email, password: password));

  @override
  Future<SignUpResult> signUp({
    required String email,
    required String password,
  }) async {
    final response = await _guard(
      () => _auth.signUp(email: email, password: password),
    );
    return response.session == null
        ? SignUpResult.confirmEmail
        : SignUpResult.signedIn;
  }

  @override
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } on AuthException {
      // Supabase clears the session on the phone before it calls the server,
      // so the user is signed out here even when that call fails.
    }
  }

  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request().timeout(_timeout);
    } on TimeoutException {
      throw AuthFailure.network;
    } on AuthException catch (error) {
      throw _toFailure(error);
    }
  }

  static AuthUser? _toUser(Session? session) {
    final user = session?.user;
    return user == null ? null : AuthUser(id: user.id, email: user.email ?? '');
  }

  static AuthFailure _toFailure(AuthException error) {
    if (error is AuthRetryableFetchException) return AuthFailure.network;
    return switch (error.code) {
      'invalid_credentials' => AuthFailure.invalidCredentials,
      'email_not_confirmed' => AuthFailure.emailNotConfirmed,
      'user_already_exists' || 'email_exists' => AuthFailure.emailTaken,
      'email_address_invalid' ||
      'validation_failed' => AuthFailure.invalidEmail,
      'weak_password' => AuthFailure.weakPassword,
      'over_request_rate_limit' ||
      'over_email_send_rate_limit' => AuthFailure.tooManyAttempts,
      _ => AuthFailure.unknown,
    };
  }
}
