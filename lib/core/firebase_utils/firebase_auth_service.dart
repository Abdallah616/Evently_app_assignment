import 'dart:developer';

import 'package:evently_app_c21/core/services/snackbar_service.dart';
import 'package:evently_app_c21/models/auth_data_request.dart';
import 'package:firebase_auth/firebase_auth.dart';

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
}
