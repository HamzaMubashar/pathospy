import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pathospy/models/country.dart';

class RecentCountriesManager {
  static FirebaseFirestore firestore = FirebaseFirestore.instance;
  static String get userId => FirebaseAuth.instance.currentUser!.uid;

  static Future<void> addRecent(Country country) async {
     await firestore
        .collection('users')
        .doc(userId)
        .collection('recentCountries')
        .doc(country.name).set({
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
      'lastViewed': Timestamp.now(),
    });

    final snapshot = await firestore
        .collection('users')
        .doc(userId)
        .collection('recentCountries')
        .orderBy('lastViewed', descending: true)
        .get();

    if (snapshot.docs.length > 5) {
      for (int i = 5; i < snapshot.docs.length; i++) {
        await snapshot.docs[i].reference.delete();
      }
    }
  }

  static Future<List<Country>> getRecentCountries() async {
    final snapshot = await firestore
        .collection('users')
        .doc(userId)
        .collection('recentCountries')
        .orderBy('lastViewed', descending: true)
        .limit(5)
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
        motto: data['moto']?? '',
        anthem: data['anthem']??'',
        scienceTech: data['scienceTech'] ?? '',
        ambulanceHelpline: data['emergencyHelpline'] ?? '',
        healthcareDesc: data['aboutHealthCare'] ?? '',
        healthcareRank: data['heathCareRank'] ?? '',
        policeHelpline: data['policeHelpline'] ?? '',
        safetyDesc: data['aboutSaftey'] ??'',
        safetyRank: data['safteyRank']?? '',
        services:  Map<String, dynamic>.from(data['services'] ?? {}),
        carRental: Map<String, dynamic>.from(data['canRental'] ?? {}),
        foodDelivery: Map<String, dynamic>.from(data['foodDelivery'] ?? {}),
        publicTransport: Map<String, dynamic>.from(data['publicTransport'] ?? {}),
        hotels: Map<String, dynamic>.from(data['findHotels'] ?? {}),
        onlineStores: Map<String, dynamic>.from(data['onlineStore'] ?? {}),
        simNetworks: (data['simNetwork'] as List<dynamic>? ?? [])
            .map((e) => e.toString())
            .toList(),
      );
    }).toList();
  }
}
