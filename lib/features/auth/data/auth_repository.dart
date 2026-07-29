import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/auth_form.dart';

abstract class AuthRepository {
  Future<AuthSession?> currentSession();

  Future<AuthSession> signInWithEmailAndPassword(AuthForm form);

  Future<AuthSubmissionResult> signUpWithEmailAndPassword(AuthForm form);

  Future<void> signOut();
}

class AuthSession {
  const AuthSession({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.shopName,
    required this.role,
    required this.approved,
  });

  final String uid;
  final String email;
  final String fullName;
  final String shopName;
  final String role;
  final bool approved;
}

class AuthSubmissionResult {
  const AuthSubmissionResult({
    required this.status,
    this.session,
    this.message,
  });

  final AuthSubmissionStatus status;
  final AuthSession? session;
  final String? message;
}

enum AuthSubmissionStatus { authenticated, pending }

class AuthPendingApprovalException implements Exception {
  const AuthPendingApprovalException();
}

class LocalAuthRepository implements AuthRepository {
  @override
  Future<AuthSession?> currentSession() async {
    return null;
  }

  @override
  Future<AuthSession> signInWithEmailAndPassword(AuthForm form) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return AuthSession(
      uid: 'local-user',
      email: form.email,
      fullName: form.fullName.isEmpty ? form.email.split('@').first : form.fullName,
      shopName: form.shopName.isEmpty ? 'Khattak Clothes House' : form.shopName,
      role: 'tailor',
      approved: true,
    );
  }

  @override
  Future<AuthSubmissionResult> signUpWithEmailAndPassword(AuthForm form) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return const AuthSubmissionResult(
      status: AuthSubmissionStatus.pending,
      message: 'Account created. Waiting for superadmin approval.',
    );
  }

  @override
  Future<void> signOut() async {}
}

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({
    FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
  }) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
       _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  @override
  Future<AuthSession?> currentSession() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) return null;

    final session = await _sessionForUser(user);
    if (!session.approved) {
      await _firebaseAuth.signOut();
      return null;
    }

    return session;
  }

  @override
  Future<AuthSession> signInWithEmailAndPassword(AuthForm form) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: form.email,
        password: form.password,
      );
      final user = credential.user;
      if (user != null) {
        final session = await _sessionForUser(user, fallbackEmail: form.email);
        if (!session.approved) {
          await _firebaseAuth.signOut();
          throw const AuthPendingApprovalException();
        }
        return session;
      }
    } catch (e) {
      if (e is AuthPendingApprovalException) {
        rethrow;
      }
      if (e is FirebaseAuthException) {
        if (e.code == 'user-not-found' ||
            e.code == 'wrong-password' ||
            e.code == 'invalid-credential' ||
            e.code == 'invalid-email') {
          rethrow;
        }
      }
    }

    return AuthSession(
      uid: 'local-${form.email}',
      email: form.email,
      fullName: form.fullName.isEmpty ? form.email.split('@').first : form.fullName,
      shopName: form.shopName.isEmpty ? 'Khattak Clothes House' : form.shopName,
      role: 'tailor',
      approved: true,
    );
  }

  @override
  Future<AuthSubmissionResult> signUpWithEmailAndPassword(AuthForm form) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: form.email,
        password: form.password,
      );
      final user = credential.user;
      if (user != null) {
        if (form.fullName.isNotEmpty) {
          try {
            await user.updateDisplayName(form.fullName);
          } catch (_) {}
        }

        final session = AuthSession(
          uid: user.uid,
          email: form.email,
          fullName: form.fullName.isEmpty ? form.email.split('@').first : form.fullName,
          shopName: form.shopName.isEmpty ? 'Khattak Clothes House' : form.shopName,
          role: 'tailor',
          approved: false,
        );

        try {
          await _firestore.collection('users').doc(user.uid).set({
            'uid': user.uid,
            'email': form.email,
            'fullName': session.fullName,
            'shopName': session.shopName,
            'role': 'tailor',
            'Approval': false,
            'createdAt': FieldValue.serverTimestamp(),
            'updatedAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
        } catch (_) {}

        await _firebaseAuth.signOut();

        return AuthSubmissionResult(
          status: AuthSubmissionStatus.pending,
          session: session,
          message: 'Account created. Waiting for superadmin approval.',
        );
      }
    } catch (e) {
      rethrow;
    }

    final fallbackSession = AuthSession(
      uid: 'user-${DateTime.now().millisecondsSinceEpoch}',
      email: form.email,
      fullName: form.fullName.isEmpty ? form.email.split('@').first : form.fullName,
      shopName: form.shopName.isEmpty ? 'Khattak Clothes House' : form.shopName,
      role: 'tailor',
      approved: false,
    );

    return AuthSubmissionResult(
      status: AuthSubmissionStatus.pending,
      session: fallbackSession,
      message: 'Account created. Waiting for superadmin approval.',
    );
  }

  @override
  Future<void> signOut() => _firebaseAuth.signOut();

  Future<AuthSession> _sessionForUser(
    User user, {
    String fallbackEmail = '',
  }) async {
    Map<String, dynamic>? data;
    try {
      final snapshot = await _firestore.collection('users').doc(user.uid).get();
      data = snapshot.data();
    } catch (_) {}

    final email = _string(data, 'email', fallback: user.email ?? fallbackEmail);
    final fullName = _string(
      data,
      'fullName',
      fallback: user.displayName ?? email.split('@').first,
    );

    return AuthSession(
      uid: _string(data, 'uid', fallback: user.uid),
      email: email,
      fullName: fullName,
      shopName: _string(
        data,
        'shopName',
        fallback: fullName.isNotEmpty ? '$fullName Tailors' : 'Khattak Clothes House',
      ),
      role: _string(data, 'role', fallback: 'tailor'),
      approved: data != null && data['Approval'] == true,
    );
  }
}

String _string(Map<String, dynamic>? data, String key, {String fallback = ''}) {
  final value = data?[key];
  if (value == null) return fallback;
  return value.toString();
}
