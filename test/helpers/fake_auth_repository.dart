import 'dart:async';

import 'package:nurtory/features/auth/domain/auth_failure.dart';
import 'package:nurtory/features/auth/domain/auth_repository.dart';
import 'package:nurtory/features/auth/domain/auth_user.dart';

const testUser = AuthUser(id: 'user-1', email: 'sample@example.com');

class FakeAuthRepository implements AuthRepository {
  new({this.currentUser});

  final _changes = StreamController<AuthUser?>.broadcast();

  /// Set it to make the next requests fail.
  AuthFailure? failure;

  /// Set it to keep a request waiting until it completes.
  Completer<void>? pending;

  SignUpResult signUpResult = SignUpResult.signedIn;
  int requests = 0;

  @override
  AuthUser? currentUser;

  @override
  Stream<AuthUser?> get userChanges => _changes.stream;

  void setUser(AuthUser? user) {
    currentUser = user;
    _changes.add(user);
  }

  @override
  Future<void> signIn({required String email, required String password}) async {
    await _request();
    setUser(AuthUser(id: 'user-1', email: email));
  }

  @override
  Future<SignUpResult> signUp({
    required String email,
    required String password,
  }) async {
    await _request();
    if (signUpResult == SignUpResult.signedIn) {
      setUser(AuthUser(id: 'user-1', email: email));
    }
    return signUpResult;
  }

  @override
  Future<void> signOut() async => setUser(null);

  Future<void> _request() async {
    requests++;
    await pending?.future;
    if (failure case final failure?) throw failure;
  }
}
