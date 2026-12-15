import 'dart:developer';

import 'package:evently_app_c21/core/services/snackbar_service.dart';
import 'package:evently_app_c21/models/auth_data_request.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

abstract class FirebaseAuthService {
  /// email and password
  static Future<bool> signIn(AuthDataRequest data) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: data.email,
        password: data.password,
      );

      return Future.value(true);
    } on FirebaseAuthException catch (e) {
      log(e.code, name: 'signInError');

      if (e.code == 'user-not-found') {
        log(e.code);
        SnackBarService.showErrorMessage('No user found for that email.');
      } else if (e.code == 'invalid-credential') {
        SnackBarService.showErrorMessage(
          'Wrong password provided for that user.',
        );
        log(e.code);
      } else {
        SnackBarService.showErrorMessage(e.code);
        log(e.code);
      }
      return Future.value(false);
    } catch (e) {
      SnackBarService.showErrorMessage('An error occurred while signing in.');
      return Future.value(false);
    }
  }

  /// email and password
  static Future<bool> signUp(AuthDataRequest data) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: data.email,
            password: data.password,
          );
      if (data.name != null && data.name!.isNotEmpty) {
        await credential.user?.updateDisplayName(data.name);
        await credential.user?.reload();
      }

      return Future.value(true);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        SnackBarService.showErrorMessage('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        SnackBarService.showErrorMessage(
          'The account already exists for that email.',
        );
      }
      return Future.value(false);
    } catch (e) {
      SnackBarService.showErrorMessage('An error occurred while signing up.');
      return Future.value(false);
    }
  }

  static Future<bool> signInWithGoogle() async {
    try {
      final GoogleSignInAccount googleUser = await GoogleSignIn.instance
          .authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      if (googleAuth.idToken == null) {
        SnackBarService.showErrorMessage(
          'Failed to retrieve Google authentication token.',
        );
        return false;
      }

      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);
      return true;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        // User dismissed the account picker; exit silently
        return false;
      }
      SnackBarService.showErrorMessage(
        'Google sign-in failed. Please try again.',
      );
      return false;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'account-exists-with-different-credential') {
        SnackBarService.showErrorMessage(
          'An account already exists with this email using a different sign-in method.',
        );
      } else {
        SnackBarService.showErrorMessage(e.message ?? e.code);
      }
      return false;
    } catch (e) {
      log(e.toString(), name: 'googleSignInError');
      SnackBarService.showErrorMessage(
        'An error occurred while signing in with Google.',
      );
      return false;
    }
  }

  static Future<void> signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn.instance.signOut();
    } catch (e) {
      SnackBarService.showErrorMessage('An error occurred while signing out.');
    }
  }
}
