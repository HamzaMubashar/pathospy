class Country {
  final String name;
  final String capital;
  final int population;
  final String flag;
  final Map<String, dynamic> languages;
  final Map<String, dynamic> currencies;
  final List<String> timezones;

  // Extra fields
  final String motto;
  final String anthem;
  final String president;
  final String scienceTech;
  final String healthcareDesc;
  final String healthcareRank;
  final String policeHelpline;
  final String ambulanceHelpline;
  final String safetyRank;
  final String safetyDesc;

  final Map<String, dynamic> services;
  final Map<String, dynamic> carRental;
  final Map<String, dynamic> publicTransport;
  final Map<String, dynamic> hotels;
  final List<String> simNetworks;
  final Map<String, dynamic> onlineStores;
  final Map<String, dynamic> foodDelivery;

  Country({
    required this.name,
    required this.capital,
    required this.population,
    required this.flag,
    this.languages = const {},
    this.currencies = const {},
    required this.timezones,
    this.motto = "",
    this.anthem = "",
    this.president = "",
    this.scienceTech = "",
    this.healthcareDesc = "",
    this.healthcareRank = "",
    this.policeHelpline = "",
    this.ambulanceHelpline = "",
    this.safetyRank = "",
    this.safetyDesc = "",
    this.services = const {},
    this.carRental = const {},
    this.publicTransport = const {},
    this.hotels = const {},
    this.simNetworks = const [],
    this.onlineStores = const {},
    this.foodDelivery = const {},
  });

  /// Parse from REST Countries API (already safe)
  factory Country.fromRestCountries(Map<String, dynamic> json) {
    final Map<String, dynamic> langs = (json['languages'] as Map?)?.map(
          (key, value) => MapEntry(key.toString(), value.toString()),
        ) ??
        <String, dynamic>{};

    final Map<String, dynamic> currs = (json['currencies'] as Map?)?.map(
          (key, value) => MapEntry(
            key.toString(),
            Map<String, dynamic>.from(value as Map),
          ),
        ) ??
        <String, dynamic>{};

    final List caps = (json['capital'] as List?) ?? const [];

    return Country(
      name: (json['name']?['common'] ?? '') as String,
      capital: caps.isNotEmpty ? caps.first as String : '',
      population: (json['population'] ?? 0) as int,
      flag: (json['flags']?['png'] ?? '') as String,
      languages: Map<String, dynamic>.from(langs),
      currencies: Map<String, dynamic>.from(currs),
      timezones: List<String>.from(json['timezones'] ?? const []),
    );
  }

  /// Deep-normalize any nested maps/lists coming from local JSON
  Country mergeExtra(Map<String, dynamic> extra) {
    dynamic normalize(dynamic value) {
      if (value is Map) {
        return value.map((k, v) => MapEntry(k.toString(), normalize(v)));
      } else if (value is List) {
        return value.map(normalize).toList();
      } else {
        return value;
      }
    }

    final Map<String, dynamic> e = Map<String, dynamic>.from(normalize(extra));

    Map<String, dynamic> mapOrEmpty(String key) {
      final v = e[key];
      return v is Map
          ? Map<String, dynamic>.from(v)
          : <String, dynamic>{};
    }

    List<String> listOfStrings(String key) {
      final v = e[key];
      if (v is List) return v.map((x) => x.toString()).toList();
      return const <String>[];
    }

    final Map<String, dynamic> healthcare = e['healthcare'] is Map
        ? Map<String, dynamic>.from(e['healthcare'] as Map)
        : const <String, dynamic>{};
    final Map<String, dynamic> safety = e['safety'] is Map
        ? Map<String, dynamic>.from(e['safety'] as Map)
        : const <String, dynamic>{};

    return Country(
        name: name,
        capital: capital,
        population: population,
        flag: flag,
        languages: languages,
        currencies: currencies,
        timezones: timezones,
        motto: (e['motto'] ?? '').toString(),
        anthem: (e['anthem'] ?? '').toString(),
        president: (e['president'] ?? '').toString(),
        scienceTech: (e['science_tech'] ?? '').toString(),
        healthcareDesc: (healthcare['description'] ?? '').toString(),
        healthcareRank: (healthcare['rank'] ?? '').toString(),
        ambulanceHelpline: (healthcare['ambulance'] ?? '').toString(),
        policeHelpline: (safety['police'] ?? '').toString(),
        safetyRank: (safety['rank'] ?? '').toString(),
        safetyDesc: (safety['description'] ?? '').toString(),
        services: mapOrEmpty('services'),
        carRental: mapOrEmpty('car_rental'),
        publicTransport: mapOrEmpty('public_transport'),
        hotels: mapOrEmpty('hotels'),
        simNetworks: listOfStrings('sim_networks'),
        onlineStores: mapOrEmpty('online_stores'),
        foodDelivery: mapOrEmpty('food_delivery'));
  }
}
