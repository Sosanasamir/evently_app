import 'package:evently/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  User? firebaseUser;
  UserModel? userModel;

  AuthProvider() {
    firebaseUser = FirebaseAuth.instance.currentUser;
    if (firebaseUser != null) {
      initUser();
    }
  }

  Future<void> initUser() async {
    firebaseUser = FirebaseAuth.instance.currentUser;
    notifyListeners();
  }

  bool get isLoggedIn => firebaseUser != null;

  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
    firebaseUser = null;
    userModel = null;
    notifyListeners();
  }
}
