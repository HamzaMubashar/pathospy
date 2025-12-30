import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:pathospy/models/country.dart';
import 'package:pathospy/services/auth_service.dart';

ValueNotifier<ExperienceService> experienceService =
    ValueNotifier(ExperienceService());

class ExperienceService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseStorage storage = FirebaseStorage.instance;
  String userID = authServices.value.currentUser!.uid;

  // Future<List<String>> uploadImages(List<File?> imageFiles) async {
  //   try {
  //     final List<String> downloadImgUrl = [];

  //     for (File? file in imageFiles) {
  //       final ref =
  //           storage.ref().child('experiencePictures').child('$userID.jpg');

  //       await ref.putFile(file!);

  //       String downloadUrl = await ref.getDownloadURL();
  //       downloadImgUrl.add(downloadUrl);
  //     }
  //     return downloadImgUrl;
  //   } catch (e) {
  //     throw Exception("Failed to upload images: $e");
  //   }
  // }

  Future<void> addExperience({
    required String uid,
    required String username,
    String? email,
    required String story,
    // required List<String> imageFiles,
    required String countryName,
    required String countryIcon,
    required bool anonymous,
  }) async {
    try {
      final user = authServices.value.currentUser;
      if (user == null) throw Exception("User not logged in");
      await firestore.collection('Userexperiences').add({
        'uid': uid,
        'name': username,
        'email': anonymous ? '' : email,
        'createdAt': FieldValue.serverTimestamp(),
        'storyexperience': story,
        // 'images': imageFiles,
        'country': countryName,
        'countryIcon': countryIcon,
        'anonymous': anonymous,
      });
    } catch (e) {
      throw Exception('Data Upload Failed: $e');
    }
  }

  Stream<QuerySnapshot> getAllExperiences() {
    return firestore
        .collection("Userexperiences")
        .orderBy("createdAt", descending: true)
        .snapshots();
  }

  Stream<QuerySnapshot> getCountryExperiences(Country country) {
    return firestore
        .collection("Userexperiences")
        .where("country", isEqualTo: country.name)
        .orderBy("createdAt", descending: true)
        .snapshots();
  }
}
