import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // REGISTER
  Future<String?> register(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // SIGN IN
  Future<String?> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // SIGN OUT
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // CHANGE PASSWORD
  Future<String?> changePassword(String newPassword) async {
    try {
      await _auth.currentUser!.updatePassword(newPassword.trim());
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // CURRENT USER
  User? get currentUser => _auth.currentUser;
}
