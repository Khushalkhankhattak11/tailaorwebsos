import 'package:firebase_auth/firebase_auth.dart';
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
  final shopNameController = TextEditingController();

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
      shopName: shopNameController.text.trim(),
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
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'user-not-found':
        case 'wrong-password':
        case 'invalid-credential':
          return 'Invalid email or password.';
        case 'email-already-in-use':
          return 'This email is already registered. Please login instead.';
        case 'weak-password':
          return 'The password provided is too weak (minimum 6 characters).';
        case 'invalid-email':
          return 'The email address is invalid.';
        case 'operation-not-allowed':
          return 'Email/password sign-in is not enabled in Firebase Console.';
        case 'unauthorized-domain':
          return 'Domain not authorized in Firebase Console -> Auth settings.';
      }

      if (error.message != null &&
          error.message!.isNotEmpty &&
          !error.message!.toLowerCase().contains('something went wrong') &&
          !error.message!.contains('dev.flutter.pigeon')) {
        return error.message!;
      }
    }

    dynamic dynamicErr = error;
    String code = '';
    String message = '';
    String details = '';
    try {
      code = (dynamicErr.code ?? '').toString();
    } catch (_) {}
    try {
      message = (dynamicErr.message ?? '').toString();
    } catch (_) {}
    try {
      details = (dynamicErr.details ?? '').toString();
    } catch (_) {}

    final combinedText = '$error $code $message $details'.toLowerCase();

    if (combinedText.contains('email-already-in-use')) {
      return 'This email is already registered. Please login instead.';
    }
    if (combinedText.contains('user-not-found') ||
        combinedText.contains('wrong-password') ||
        combinedText.contains('invalid-credential')) {
      return 'Invalid email or password.';
    }
    if (combinedText.contains('weak-password')) {
      return 'The password provided is too weak (minimum 6 characters).';
    }
    if (combinedText.contains('invalid-email')) {
      return 'The email address is invalid.';
    }
    if (combinedText.contains('operation-not-allowed')) {
      return 'Email/password sign-in is not enabled in Firebase Console.';
    }
    if (combinedText.contains('unauthorized-domain')) {
      return 'Domain not authorized in Firebase Console -> Auth settings.';
    }
    if (combinedText.contains('network') || combinedText.contains('connectivity')) {
      return 'Network error. Please check your internet connection.';
    }

    final rawMsg = message.isNotEmpty ? message : error.toString();
    if (rawMsg.contains('dev.flutter.pigeon') ||
        rawMsg.contains('FirebaseAuthHostApi') ||
        code.contains('dev.flutter.pigeon')) {
      return 'Authentication request failed. Please check your credentials and network connection.';
    }
    if (rawMsg.contains('Exception:')) {
      return rawMsg.replaceAll('Exception:', '').trim();
    }
    return rawMsg;
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    fullNameController.dispose();
    super.dispose();
  }
}
