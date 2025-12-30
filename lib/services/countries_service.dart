import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

import '../models/country.dart';

class CountryService {
  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  final String restUrl =
      'https://restcountries.com/v3.1/all?fields=name,capital,population,flags,languages,currencies,timezones';

  Future<List<Country>> fetchCountries() async {
    // Load local JSON
    final extraData = await rootBundle.loadString('assets/countries.json');
    final Map<String, dynamic> extraJson =
        Map<String, dynamic>.from(json.decode(extraData) as Map);

    // Load REST API
    final response = await http.get(Uri.parse(restUrl));
    if (response.statusCode != 200) throw Exception('Error loading countries');

    final List<dynamic> data = json.decode(response.body) as List<dynamic>;

    List<Country> countries = data.map<Country>((item) {
      final country =
          Country.fromRestCountries(Map<String, dynamic>.from(item as Map));

      final dynamic rawExtra = extraJson[country.name];
      final Map<String, dynamic> extra = rawExtra is Map
          ? Map<String, dynamic>.from(rawExtra)
          : const <String, dynamic>{};

      try {
        return country.mergeExtra(extra);
      } catch (e, st) {
        debugPrint('mergeExtra failed for ${country.name}: $e\n$st');
        // Still return the base country to avoid total failure
        return country;
      }
    }).toList();

    countries.sort(
      (a, b) => a.name.compareTo(b.name),
    );

    return countries;
  }

  // Future<void> savedCountry(Country country)async{
  //  await firebaseFirestore.collection('saved_Countries').doc(country.name).set({
  //   'name':country.name,
  //   ''
  //  })
  // }
}

