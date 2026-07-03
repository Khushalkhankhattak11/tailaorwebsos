import 'package:flutter/material.dart';

import '../../../core/config/app_content.dart';
import '../data/auth_repository.dart';
import '../models/auth_form.dart';

enum AuthMode { login, signup }

class AuthViewModel extends ChangeNotifier {
  AuthViewModel({required this.authRepository, required AppContent appContent})
    : content = appContent {
    _restoreSession();
  }

  final AuthRepository authRepository;
  final AppContent content;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final fullNameController = TextEditingController();

  AuthMode _mode = AuthMode.login;
  bool _obscurePassword = true;
  bool _isSubmitting = false;
  bool _isCheckingSession = true;
  bool _isAuthenticated = false;
  String? _message;
  bool _messageIsError = false;
  String _signedInEmail = '';
  AuthSession? _session;

  AuthMode get mode => _mode;
  bool get isLogin => _mode == AuthMode.login;
  bool get obscurePassword => _obscurePassword;
  bool get isSubmitting => _isSubmitting;
  bool get isCheckingSession => _isCheckingSession;
  bool get isAuthenticated => _isAuthenticated;
  String? get message => _message;
  bool get messageIsError => _messageIsError;
  String get signedInEmail => _signedInEmail;
  AuthSession? get session => _session;

  void showLogin() {
    if (isLogin) return;
    _mode = AuthMode.login;
    _message = null;
    _messageIsError = false;
    notifyListeners();
  }

  void showSignup() {
    if (!isLogin) return;
    _mode = AuthMode.signup;
    _message = null;
    _messageIsError = false;
    notifyListeners();
  }

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  Future<void> submit() async {
    _setSubmitting(true);

    final form = AuthForm(
      email: emailController.text.trim(),
      password: passwordController.text,
      fullName: fullNameController.text.trim(),
    );

    try {
      if (isLogin) {
        final session = await authRepository.signInWithEmailAndPassword(form);
        _setSession(session);
        _isAuthenticated = true;
        _message = null;
        _messageIsError = false;
      } else {
        final result = await authRepository.signUpWithEmailAndPassword(form);
        if (result.status == AuthSubmissionStatus.authenticated &&
            result.session != null) {
          _setSession(result.session!);
          _isAuthenticated = true;
          _message = null;
          _messageIsError = false;
        } else {
          _isAuthenticated = false;
          _mode = AuthMode.login;
          _message =
              result.message ??
              'Account created. Waiting for superadmin approval.';
          _messageIsError = false;
          passwordController.clear();
        }
      }
    } on AuthPendingApprovalException {
      _isAuthenticated = false;
      _message =
          'Your account is pending approval. Please wait for superadmin approval.';
      _messageIsError = true;
      passwordController.clear();
    } catch (error) {
      _isAuthenticated = false;
      _message = _friendlyError(error);
      _messageIsError = true;
    }
    _setSubmitting(false);
  }

  Future<void> logout() async {
    await authRepository.signOut();
    _isAuthenticated = false;
    _session = null;
    _signedInEmail = '';
    _mode = AuthMode.login;
    _message = null;
    _messageIsError = false;
    passwordController.clear();
    notifyListeners();
  }

  String? validateRequired(String label, String? value) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  String? validateEmail(String? value) {
    final requiredMessage = validateRequired(content.auth.emailLabel, value);
    if (requiredMessage != null) return requiredMessage;

    final email = value!.trim();
    if (!email.contains('@') || !email.contains('.')) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? validatePassword(String? value) {
    final requiredMessage = validateRequired(content.auth.passwordLabel, value);
    if (requiredMessage != null) return requiredMessage;

    if (value!.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  void _setSubmitting(bool value) {
    _isSubmitting = value;
    notifyListeners();
  }

  Future<void> _restoreSession() async {
    try {
      final session = await authRepository.currentSession();
      if (session != null) {
        _setSession(session);
        _isAuthenticated = true;
      }
    } catch (_) {
      _isAuthenticated = false;
    }

    _isCheckingSession = false;
    notifyListeners();
  }

  void _setSession(AuthSession session) {
    _session = session;
    _signedInEmail = session.email;
  }

  String _friendlyError(Object error) {
    final text = error.toString().toLowerCase();
    if (text.contains('user-not-found') ||
        text.contains('wrong-password') ||
        text.contains('invalid-credential')) {
      return 'Invalid email or password.';
    }
    if (text.contains('email-already-in-use')) {
      return 'This email is already registered. Please login instead.';
    }
    if (text.contains('network')) {
      return 'Network error. Please check your internet connection.';
    }
    return 'Something went wrong. Please try again.';
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    fullNameController.dispose();
    super.dispose();
  }
}
