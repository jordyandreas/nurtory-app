/// Why signing in or up did not work, in terms the app can explain.
enum AuthFailure implements Exception {
  invalidCredentials,
  emailNotConfirmed,
  emailTaken,
  invalidEmail,
  weakPassword,
  tooManyAttempts,
  network,
  unknown,
}
