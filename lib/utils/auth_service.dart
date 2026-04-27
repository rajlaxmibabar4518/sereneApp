import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  static final _auth = FirebaseAuth.instance;
  static final _google = GoogleSignIn();

  // 🔥 ALWAYS SHOW ACCOUNT PICKER
  static Future<User?> signInWithGoogle() async {
    try {
      // ✅ FORCE LOGOUT FIRST (THIS IS THE KEY)
      await _google.signOut();

      // Optional (extra safe)
      await _auth.signOut();

      // 🔥 NOW THIS WILL ALWAYS SHOW ACCOUNT CHOOSER
      final googleUser = await _google.signIn();

      if (googleUser == null) return null;

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCred =
      await _auth.signInWithCredential(credential);

      return userCred.user;
    } catch (e) {
      print("Google login error: $e");
      return null;
    }
  }

  // ANONYMOUS
  static Future<User?> signInAnonymously() async {
    final userCred = await _auth.signInAnonymously();
    return userCred.user;
  }

  // LOGOUT
  static Future<void> logout() async {
    await _google.signOut();
    await _auth.signOut();
  }
}