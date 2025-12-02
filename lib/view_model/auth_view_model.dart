import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AuthViewModel extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? user;
  bool loading = false;

  // Sign in with Apple
  Future<bool> signInWithApple() async {
    try {
      loading = true;
      notifyListeners();

      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final oauthCredential = OAuthProvider("apple.com").credential(
        idToken: credential.identityToken,
        accessToken: credential.authorizationCode,
      );

      final result = await _auth.signInWithCredential(oauthCredential);

      user = result.user;

      loading = false;
      notifyListeners();
      return user != null;
    } catch (e) {
      loading = false;
      notifyListeners();
      debugPrint("Apple Sign-In Error: $e");
      return false;
    }
  }
}
