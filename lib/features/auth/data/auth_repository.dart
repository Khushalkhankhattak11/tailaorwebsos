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
  const AuthSession({required this.email});

  final String email;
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
    return AuthSession(email: form.email);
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

    final approved = await _isApproved(user.uid);
    if (!approved) {
      await _firebaseAuth.signOut();
      return null;
    }

    return AuthSession(email: user.email ?? '');
  }

  @override
  Future<AuthSession> signInWithEmailAndPassword(AuthForm form) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: form.email,
      password: form.password,
    );
    final user = credential.user;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'missing-user',
        message: 'Unable to read signed-in user.',
      );
    }

    final approved = await _isApproved(user.uid);
    if (!approved) {
      await _firebaseAuth.signOut();
      throw const AuthPendingApprovalException();
    }

    return AuthSession(email: user.email ?? form.email);
  }

  @override
  Future<AuthSubmissionResult> signUpWithEmailAndPassword(AuthForm form) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: form.email,
      password: form.password,
    );
    final user = credential.user;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'missing-user',
        message: 'Unable to create user account.',
      );
    }

    if (form.fullName.isNotEmpty) {
      await user.updateDisplayName(form.fullName);
    }

    await _firestore.collection('users').doc(user.uid).set({
      'uid': user.uid,
      'email': form.email,
      'fullName': form.fullName,
      'role': 'tailor',
      'Approval': false,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    await _firebaseAuth.signOut();

    return const AuthSubmissionResult(
      status: AuthSubmissionStatus.pending,
      message: 'Account created. Waiting for superadmin approval.',
    );
  }

  @override
  Future<void> signOut() => _firebaseAuth.signOut();

  Future<bool> _isApproved(String uid) async {
    final snapshot = await _firestore.collection('users').doc(uid).get();
    final data = snapshot.data();
    if (data == null) return false;

    return data['Approval'] == true;
  }
}
