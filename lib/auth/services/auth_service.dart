import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  FirebaseAuth auth = FirebaseAuth.instance;

  // Sign Up

  Future<void> signUp(String userEmail, String userPassword) async {
    try {
      await auth.createUserWithEmailAndPassword(
        email: userEmail,
        password: userPassword,
      );
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Sign-up failed. Please try again.';
    } catch (e) {
      throw 'Sign-up failed. Please try again.';
    }
  }

  // Login

  Future<void> login(String userEmail, String userPassword) async {
    try {
      await auth.signInWithEmailAndPassword(
        email: userEmail,
        password: userPassword,
      );
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Login failed. Please try again.';
    } catch (e) {
      throw 'Login failed. Please try again.';
    }
  }

  // Anonymous

  Future<void> signInAnonymously() async {
    try {
      await auth.signInAnonymously();
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Guest sign-in failed. Please try again.';
    } catch (e) {
      throw 'Guest sign-in failed. Please try again.';
    }
  }

  // Forget Password

  Future<void> resetPassword(String email) async {
    try {
      await auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Password reset failed. Please try again.';
    } catch (e) {
      throw 'Password reset failed. Please try again.';
    }
  }

  // Logout

  Future<void> logOut() async {
    await auth.signOut();
  }
}
