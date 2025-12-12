import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter_application_1/core/shared_prefs/local_storage.dart';

class LoginViewModel extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;

  Future<bool> login(String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      await AppLocalStorage.saveLoginState(true);
      await AppLocalStorage.saveEmail(email);

      isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = "Login failed";
      isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
