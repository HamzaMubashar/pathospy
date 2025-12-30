import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pathospy/models/country.dart';

class SavedCountryService {
  static FirebaseFirestore firestore = FirebaseFirestore.instance;
  static String get userId => FirebaseAuth.instance.currentUser!.uid;

  Future<void> saveCountry(Country country) async {
    await firestore
        .collection('users')
        .doc(userId)
        .collection('savedCountries')
        .doc(country.name)
        .set({
      'name': country.name,
      'flag': country.flag,
      'capital': country.capital,
      'population': country.population,
      'language': country.languages,
      'timezones': country.timezones,
      'currencies': country.currencies,
      'moto': country.motto,
      'anthem': country.anthem,
      'scienceTech': country.scienceTech,
      'emergencyHelpline': country.ambulanceHelpline,
      'heathCareRank': country.healthcareRank,
      'aboutHealthCare': country.healthcareDesc,
      'policeHelpline': country.policeHelpline,
      'safteyRank': country.safetyRank,
      'aboutSaftey': country.safetyDesc,
      'services': country.services,
      'canRental': country.carRental,
      'publicTransport': country.publicTransport,
      'findHotels': country.hotels,
      'simNetwork': country.simNetworks,
      'onlineStore': country.onlineStores,
      'foodDelivery': country.foodDelivery,
    });
  }

  Future<void> unSaveCountry(Country country) async {
    await firestore
        .collection('users')
        .doc(userId)
        .collection('savedCountries')
        .doc(country.name)
        .delete();
  }
  Future<bool> isCountrySaved(Country country) async {

    final doc = await firestore
        .collection('users')
        .doc(userId)
        .collection('savedCountries')
        .doc(country.name)
        .get();

    return doc.exists;
  }

  Future<List<Country>> getSavedCountries() async {
    final snapshot = await firestore
        .collection('users')
        .doc(userId)
        .collection('savedCountries')
        .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return Country(
        name: data['name'] ?? '',
        capital: data['capital'] ?? '',
        population: data['population'] ?? '',
        flag: data['flag'] ?? '',
        languages: Map<String, dynamic>.from(data['language'] ?? {}),
        currencies: Map<String, dynamic>.from(data['currencies'] ?? {}),
        timezones: (data['timezones'] as List<dynamic>? ?? [])
            .map((e) => e.toString())
            .toList(),
        motto: data['moto'] ?? '',
        anthem: data['anthem'] ?? '',
        scienceTech: data['scienceTech'] ?? '',
        ambulanceHelpline: data['emergencyHelpline'] ?? '',
        healthcareDesc: data['aboutHealthCare'] ?? '',
        healthcareRank: data['heathCareRank'] ?? '',
        policeHelpline: data['policeHelpline'] ?? '',
        safetyDesc: data['aboutSaftey'] ?? '',
        safetyRank: data['safteyRank'] ?? '',
        services: Map<String, dynamic>.from(data['services'] ?? {}),
        carRental: Map<String, dynamic>.from(data['canRental'] ?? {}),
        foodDelivery: Map<String, dynamic>.from(data['foodDelivery'] ?? {}),
        publicTransport:
            Map<String, dynamic>.from(data['publicTransport'] ?? {}),
        hotels: Map<String, dynamic>.from(data['findHotels'] ?? {}),
        onlineStores: Map<String, dynamic>.from(data['onlineStore'] ?? {}),
        simNetworks: (data['simNetwork'] as List<dynamic>? ?? [])
            .map((e) => e.toString())
            .toList(),
      );
    }).toList();
  }

  Future<void> incrementCountriesVieww(Country country) async {
    final refdoc = firestore.collection('countryViews').doc(country.name);

    final doc = await refdoc.get();

    if (doc.exists) {
      final data = doc.data() as Map<String, dynamic>;
      final viewsByUser = Map<String, dynamic>.from(data['viewsByUser'] ?? {});

      if (viewsByUser.containsKey(userId)) {
        return;
      }
      await refdoc.set({
        'viewsByUser': {
          userId: true,
        },
        'totalViews': FieldValue.increment(1),
      }, SetOptions(merge: true));
    } else {
      await refdoc.set({
        'name': country.name,
        'totalViews': 1,
        'viewsByUser': {
          userId: true,
        }
      });
    }
  }

  Stream<int> getCountryViews(String countryName) {
    final docRef = firestore.collection('countryViews').doc(countryName);

    return docRef.snapshots().map((snapshot) {
      if (!snapshot.exists) return 0;
      final data = snapshot.data() as Map<String, dynamic>;
      return data['totalViews'] ?? 0;
    });
  }

  Future<void> saveHelpfulCountry(Country country) async {
    await firestore
        .collection('users')
        .doc(userId)
        .collection('helpfulCountries')
        .doc(country.name)
        .set({
      'name': country.name,
    });
  }

  Future<void> incrementHelpFulCountries(Country country) async {
    final refdoc = firestore.collection('helpfulCountries').doc(country.name);

    final doc = await refdoc.get();

    if (doc.exists) {
      final data = doc.data() as Map<String, dynamic>;
      final  likeByUser= Map<String, dynamic>.from(data['likeByUser'] ?? {});

      if (likeByUser.containsKey(userId)) {
        return;
      }
      await refdoc.set({
        'likeByUser': {
          userId: true,
        },
        'totalhelpful': FieldValue.increment(1),
      }, SetOptions(merge: true));
    } else {
      await refdoc.set({
        'name': country.name,
        'totalhelpful': 1,
        'likeByUser': {
          userId: true,
        }
      });
    }
  }

  Future<void> decrementCountryView(Country country) async {
  final docRef = FirebaseFirestore.instance
      .collection('helpfulCountries')
      .doc(country.name);

  final doc = await docRef.get();

  if (!doc.exists) return; // nothing to decrement

  final data = doc.data() as Map<String, dynamic>;
  final likeByUser = Map<String, dynamic>.from(data['likeByUser'] ?? {});

  if (likeByUser.containsKey(userId)) {
  // Only decrement if this user has viewed before
    likeByUser.remove(userId); // remove user entry

    await docRef.update({
      'likeByUser': likeByUser,
      'totalhelpful': (data['totalhelpful'] ?? 1) > 0
          ? FieldValue.increment(-1)
          : 0, // prevent negative
    });
  }
}


  Future<void> deleteHelpfulCountry(Country country) async {
    await firestore
        .collection('users')
        .doc(userId)
        .collection('helpfulCountries')
        .doc(country.name)
        .delete();
  }

  Future<bool> isCountryhelpful(Country country) async {
    final doc = await firestore
        .collection('users')
        .doc(userId)
        .collection('helpfulCountries')
        .doc(country.name)
        .get();

    return doc.exists;
  }

  Stream<int> getHelpulCountries(String countryName) {
    final docRef = FirebaseFirestore.instance
        .collection('helpfulCountries')
        .doc(countryName
        );

    return docRef.snapshots().map((snapshot) {
      if (!snapshot.exists) return 0;
      final data = snapshot.data() as Map<String, dynamic>;
      return data['totalhelpful'] ?? 0;
    });
  }
}
