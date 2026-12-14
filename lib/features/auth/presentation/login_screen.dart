import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/language/language_button.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/features/auth/auth_providers.dart';
import 'package:nurtory/features/auth/domain/auth_failure.dart';
import 'package:nurtory/features/auth/domain/auth_repository.dart';
import 'package:nurtory/features/auth/domain/credentials.dart';
import 'package:nurtory/l10n/l10n.dart';

enum _Mode { signIn, signUp }

class LoginScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  _Mode _mode = _Mode.signIn;
  bool _showPassword = false;
  bool _busy = false;
  bool _confirmEmail = false;
  AuthFailure? _failure;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy || !_form.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _failure = null;
      _confirmEmail = false;
    });

    final repository = ref.read(authRepositoryProvider);
    final email = _email.text.trim();
    final password = _password.text;
    AuthFailure? failure;
    var confirmEmail = false;
    try {
      switch (_mode) {
        case _Mode.signIn:
          await repository.signIn(email: email, password: password);
        case _Mode.signUp:
          final result = await repository.signUp(
            email: email,
            password: password,
          );
          confirmEmail = result == SignUpResult.confirmEmail;
      }
      // Lets the phone offer to save the password.
      TextInput.finishAutofillContext();
    } on AuthFailure catch (error) {
      failure = error;
    }

    // After a successful sign-in the router has already left this screen.
    if (!mounted) return;
    setState(() {
      _busy = false;
      _failure = failure;
      _confirmEmail = confirmEmail;
    });
  }

  void _switchMode(_Mode mode) => setState(() {
    _mode = mode;
    _failure = null;
    _confirmEmail = false;
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final signingUp = _mode == _Mode.signUp;

    return Scaffold(
      appBar: AppBar(actions: const [LanguageButton()]),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Gap.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: AutofillGroup(
                child: Form(
                  key: _form,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Image.asset(
                        'assets/images/logo.png',
                        height: 72,
                        excludeFromSemantics: true,
                      ),
                      const SizedBox(height: Gap.md),
                      Text(
                        'Nurtory',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: Gap.xl),
                      SegmentedButton<_Mode>(
                        showSelectedIcon: false,
                        segments: [
                          ButtonSegment(
                            value: _Mode.signIn,
                            label: Text(l10n.authSignIn),
                          ),
                          ButtonSegment(
                            value: _Mode.signUp,
                            label: Text(l10n.authSignUp),
                          ),
                        ],
                        selected: {_mode},
                        onSelectionChanged: _busy
                            ? null
                            : (selected) => _switchMode(selected.single),
                      ),
                      const SizedBox(height: Gap.lg),
                      TextFormField(
                        controller: _email,
                        enabled: !_busy,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autocorrect: false,
                        autofillHints: const [AutofillHints.email],
                        decoration: InputDecoration(labelText: l10n.authEmail),
                        validator: (value) => Credentials.isValidEmail(value!)
                            ? null
                            : l10n.authEmailInvalid,
                      ),
                      const SizedBox(height: Gap.md),
                      TextFormField(
                        controller: _password,
                        enabled: !_busy,
                        obscureText: !_showPassword,
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (_) => _submit(),
                        autofillHints: [
                          if (signingUp)
                            AutofillHints.newPassword
                          else
                            AutofillHints.password,
                        ],
                        decoration: InputDecoration(
                          labelText: l10n.authPassword,
                          helperText: signingUp ? l10n.authPasswordHint : null,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _showPassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                            ),
                            tooltip: _showPassword
                                ? l10n.authHidePassword
                                : l10n.authShowPassword,
                            onPressed: () =>
                                setState(() => _showPassword = !_showPassword),
                          ),
                        ),
                        validator: (value) =>
                            Credentials.isValidPassword(value!)
                            ? null
                            : l10n.authPasswordShort,
                      ),
                      if (_failure case final failure?)
                        _Message(
                          _failureText(l10n, failure),
                          color: theme.colorScheme.error,
                        ),
                      if (_confirmEmail)
                        _Message(
                          l10n.authConfirmEmail,
                          color: theme.colorScheme.onSurface,
                        ),
                      const SizedBox(height: Gap.xl),
                      FilledButton(
                        onPressed: _busy ? null : _submit,
                        child: _busy
                            ? const SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                signingUp
                                    ? l10n.authCreateAccount
                                    : l10n.authSignIn,
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String _failureText(AppLocalizations l10n, AuthFailure failure) =>
    switch (failure) {
      AuthFailure.invalidCredentials => l10n.authErrorCredentials,
      AuthFailure.emailNotConfirmed => l10n.authConfirmEmail,
      AuthFailure.emailTaken => l10n.authErrorEmailTaken,
      AuthFailure.invalidEmail => l10n.authEmailInvalid,
      AuthFailure.weakPassword => l10n.authErrorWeakPassword,
      AuthFailure.tooManyAttempts => l10n.authErrorTooMany,
      AuthFailure.network => l10n.authErrorNetwork,
      AuthFailure.unknown => l10n.authErrorUnknown,
    };

class _Message extends StatelessWidget {
  const new(this.text, {required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: Gap.md),
    // Screen readers announce the message when it appears.
    child: Semantics(
      liveRegion: true,
      child: Text(text, style: TextStyle(color: color)),
    ),
  );
}
