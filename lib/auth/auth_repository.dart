import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthFailure implements Exception {
  const AuthFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

class AuthRepository extends ChangeNotifier {
  AuthRepository() {
    _subscription = _auth.authStateChanges().listen((user) {
      _user = user;
      _isInitialized = true;
      notifyListeners();
    });
  }

  final FirebaseAuth _auth = FirebaseAuth.instance;
  late final StreamSubscription<User?> _subscription;

  User? _user;
  bool _isInitialized = false;
  bool _isLoading = false;

  User? get user => _user;

  bool get isInitialized => _isInitialized;

  bool get isLoading => _isLoading;

  Future<void> signIn(String email, String password) => _request(
    () => _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    ),
  );

  Future<void> signUp(String email, String password) => _request(
    () => _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    ),
  );

  Future<void> sendPasswordReset(String email) =>
      _request(() => _auth.sendPasswordResetEmail(email: email.trim()));

  Future<void> signOut() => _auth.signOut();

  Future<void> _request(Future<void> Function() action) async {
    _setLoading(true);
    try {
      await action();
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_messageFor(e));
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  static String _messageFor(FirebaseAuthException e) => switch (e.code) {
    'invalid-email' => 'That email address is not valid.',
    'user-not-found' => 'No account exists for that email.',
    'wrong-password' || 'invalid-credential' => 'Incorrect email or password.',
    'email-already-in-use' => 'An account already exists for that email.',
    'weak-password' => 'That password is too weak. Use at least 6 characters.',
    'user-disabled' => 'This account has been disabled.',
    'too-many-requests' => 'Too many attempts. Wait a moment and try again.',
    'network-request-failed' =>
      'No internet connection. Check your network and try again.',
    'operation-not-allowed' =>
      'Email/password sign-in is not enabled in Firebase.',
    _ => e.message ?? 'Something went wrong. Please try again.',
  };

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
