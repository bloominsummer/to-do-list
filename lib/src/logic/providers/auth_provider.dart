import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myapp/src/services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _user;

  User? get user => _user;
  Stream<User?> get userStream => _authService.user;

  AuthProvider() {
    _authService.user.listen((user) {
      _user = user;
      notifyListeners();
    });
  }

  bool get isAuthenticated => _user != null;

  Future<User?> signInWithGoogle() async {
    final user = await _authService.signInWithGoogle();
    _user = user;
    notifyListeners();
    return user;
  }

  Future<User?> createUserWithEmailAndPassword(String email, String password) async {
    final user = await _authService.createUserWithEmailAndPassword(email, password);
    _user = user;
    notifyListeners();
    return user;
  }

  Future<User?> signInWithEmailAndPassword(String email, String password) async {
    final user = await _authService.signInWithEmailAndPassword(email, password);
    _user = user;
    notifyListeners();
    return user;
  }

  Future<void> signOut() async {
    await _authService.signOut();
    _user = null;
    notifyListeners();
  }
}
