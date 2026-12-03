import 'package:flutter/material.dart';

import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class LoginState extends ChangeNotifier {
  LoginState() {
    _sub = FirebaseAuth.instance.authStateChanges().listen((user) {
      _user = user;
      notifyListeners();
    });
  }

  late final StreamSubscription<User?> _sub;
  User? _user = FirebaseAuth.instance.currentUser;

  User? get user => _user;
  bool get isLoggedIn => _user != null;

  Future<void> logout() => FirebaseAuth.instance.signOut();

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }

  /*
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  void login() {
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
  */
}

final LoginState loginState = LoginState();
