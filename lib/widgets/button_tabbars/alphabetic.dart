import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/detail_screen.dart';
import 'package:pathospy/models/country.dart';
import 'package:pathospy/services/countries_service.dart';
import 'package:pathospy/services/recent_country_service.dart';
import 'package:pathospy/services/saved_country_service.dart';
import 'package:pathospy/widgets/transiton_route.dart';

class Alphabetic extends StatefulWidget {
  final List<Country> allCountries;
  final List<Country> filterCountries;
  final String query;
  const Alphabetic(
      {super.key, required this.allCountries,
      required this.filterCountries,
      required this.query});
  @override
  State<Alphabetic> createState() => _AlphabeticState();
}

class _AlphabeticState extends State<Alphabetic> {
  late Future<List<Country>> futureCountries;

  @override
  void initState() {
    // TODO: implement initState
    futureCountries = CountryService().fetchCountries();

    super.initState();
  }

  Future<void> onCountryTap(Country country) async {
    await RecentCountriesManager.addRecent(country);
    await SavedCountryService().incrementCountriesVieww(country);
    await Navigator.push(
        context,
        createRoute(
            DetailScreen(
              country: country,
            ),
            600));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: FutureBuilder<List<Country>>(
        future: futureCountries,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
                child: CircularProgressIndicator(
              color: whiteTheme,
            ));
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No countries found"));
          } else {
            final countries = widget.query.isEmpty
                ? widget.allCountries
                : widget.filterCountries;

            return ListView.builder(
                itemCount: countries.length,
                itemBuilder: (context, index) {
                  if (index >= countries.length) {
                    return const SizedBox.shrink();
                  }
                  final country = countries[index];
                  return Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          onCountryTap(country);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          width: 430.w,
                          height: 40.h,
                          color: index.isOdd
                              ? pinkTheme
                              : whiteTheme.withOpacity(0.3),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Image.network(
                                    country.flag,
                                    width: 26.w,
                                    height: 26.w,
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  SizedBox(
                                    width: 311.w,
                                    child: Text(
                                      overflow: TextOverflow.ellipsis,
                                      country.name,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: whiteTheme,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Icon(
                                Icons.arrow_forward,
                                size: 20.sp,
                                color: whiteTheme,
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                });
          }
        },
      ),
    );
  }
}
