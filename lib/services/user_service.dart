import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
// import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

ValueNotifier<UserService> userService = ValueNotifier(UserService());

class UserService {
  final FirebaseStorage storage = FirebaseStorage.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  // String uid = authServices.value.currentUser!.uid;

  // Future<String> uploadProfileImage(final imageFile, String uid) async {
  //   try {
  //     // Create a reference in Firebase Storage
  //     final ref = storage.ref().child('profilePics').child('$uid.jpg');

  //     // Upload the file
  //     UploadTask uploadTask = ref.putFile(imageFile);
  //     // Wait for upload to complete
  //     TaskSnapshot snap = await uploadTask;

  //     // Get the download URL
  //     String downloadUrl = await snap.ref.getDownloadURL();

  //     return downloadUrl;
  //   } catch (e) {
  //     print('Error uploading image: $e');
  //     rethrow; // Let the calling code handle the error
  //   }
  // }

  Future<void> setUserData({
    required String uid,
    required String username,
    required String email,
    // required String image,
  }) async {
    try {
     

      await firestore.collection('users').doc(uid).set({
        'username': username,
        'email': email,
        // 'ProfileimageUrl': image,
        'CreateAt': Timestamp.now()
      });
    } catch (e) {
      rethrow ;
    }
  }

  Future<void> deleteUserData({
    required String uid,
  }) async {
    try {
      await firestore.collection('users').doc(uid).delete();
    } catch (e) {
      print('Failed: $e');
    }
  }

  Future<Map<String, dynamic>?> getUserData({
    required String uid,
  }) async {
    try {
      DocumentSnapshot userDoc =
          await firestore.collection('users').doc(uid).get();

      if (userDoc.exists) {
        return userDoc.data() as Map<String, dynamic>;
      } else {
        return null; // No document found
      }
    } catch (e) {
      print('Error fetching user data: $e');
      return null;
    }
  }

  Future<void> updateEmail({
    required String uid,
    required String newEmail,
  }) async {
    try {
      await firestore.collection('users').doc(uid).update({
        'email': newEmail,
      });
    } catch (e) {
      print('failed: $e');
    }
  }
}
