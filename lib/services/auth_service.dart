import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

ValueNotifier<AuthServices> authServices = ValueNotifier(AuthServices());

class AuthServices {
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  User? get currentUser => firebaseAuth.currentUser;

  Stream<User?> get authStateChange => firebaseAuth.authStateChanges();

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    return await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<UserCredential> createAccount({
    required String email,
    required String password,
  }) async {
    return await firebaseAuth.createUserWithEmailAndPassword(
        email: email, password: password);
  }

  Future<void> logout() async {
    await firebaseAuth.signOut();
  }

  Future<void> resetPassword({
    required String email,
  }) async {
    await firebaseAuth.sendPasswordResetEmail(email: email);
  }

  Future<void> deleteAccount({
    required String email,
    required String password,
  }) async {
    AuthCredential credential =
        EmailAuthProvider.credential(email: email, password: password);
    await currentUser!.reauthenticateWithCredential(credential);
    await currentUser!.delete();
    await firebaseAuth.signOut();
  }

  Future<void> changePassword({
    required String email,
    required String currentPassword,
    required String newPassword,
  }) async {
    AuthCredential credential =
        EmailAuthProvider.credential(email: email, password: currentPassword);
    await currentUser!.reauthenticateWithCredential(credential);
    await currentUser!.updatePassword(newPassword);
  }

  Future<void> requestChangeEmail()async{

    if(currentUser!.emailVerified){
await currentUser!.sendEmailVerification(
       ActionCodeSettings(
      url: 'https://pathospy-c17e9.firebaseapp.com/__/auth/action',
      handleCodeInApp: true,
      androidPackageName: 'com.example.pathospy',
      androidInstallApp: true,
      androidMinimumVersion: '23',
      iOSBundleId: 'com.example.pathospy',
    ),
    );
    }else{
      throw Exception('Your email is already verified. You can change it directly.');
    }
    
  }

  Future<void> changeEmail({
    required String newEmail,
    required String password,
  }) async {
    AuthCredential credential = EmailAuthProvider.credential(
        email: currentUser!.email.toString(), password: password);
    await currentUser!.reauthenticateWithCredential(credential);

    ActionCodeSettings actionCodeSettings = ActionCodeSettings(
      url: 'https://pathospy-c17e9.firebaseapp.com/__/auth/action',
      handleCodeInApp: true,
      androidPackageName: 'com.example.pathospy',
      androidInstallApp: true,
      androidMinimumVersion: '23',
      iOSBundleId: 'com.example.pathospy',
    );
    await currentUser!.verifyBeforeUpdateEmail(newEmail,actionCodeSettings);
    
  }
}
