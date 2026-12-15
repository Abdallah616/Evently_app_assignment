import 'dart:developer';

import 'package:evently_app_c21/core/config/constants/app_strings.dart';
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
        SnackBarService.showErrorMessage(AppStrings.noUserFoundEmail);
      } else if (e.code == 'invalid-credential') {
        SnackBarService.showErrorMessage(AppStrings.wrongPasswordProvided);
        log(e.code);
      } else {
        SnackBarService.showErrorMessage(e.code);
        log(e.code);
      }
      return Future.value(false);
    } catch (e) {
      SnackBarService.showErrorMessage(AppStrings.errorOccurredSigningIn);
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
        SnackBarService.showErrorMessage(AppStrings.passwordTooWeak);
      } else if (e.code == 'email-already-in-use') {
        SnackBarService.showErrorMessage(AppStrings.accountAlreadyExistsEmail);
      }
      return Future.value(false);
    } catch (e) {
      SnackBarService.showErrorMessage(AppStrings.errorOccurredSigningUp);
      return Future.value(false);
    }
  }

  static Future<bool> signInWithGoogle() async {
    try {
      final GoogleSignInAccount googleUser = await GoogleSignIn.instance
          .authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      if (googleAuth.idToken == null) {
        SnackBarService.showErrorMessage(AppStrings.failedRetrieveGoogleToken);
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
      SnackBarService.showErrorMessage(AppStrings.googleSignInFailed);
      return false;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'account-exists-with-different-credential') {
        SnackBarService.showErrorMessage(
          AppStrings.accountExistsDifferentCredential,
        );
      } else {
        SnackBarService.showErrorMessage(e.message ?? e.code);
      }
      return false;
    } catch (e) {
      SnackBarService.showErrorMessage(AppStrings.errorOccurredSigningInGoogle);
      return false;
    }
  }

  static Future<void> signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn.instance.signOut();
    } catch (e) {
      SnackBarService.showErrorMessage(AppStrings.errorOccurredSigningOut);
    }
  }
}
