import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/detail_screen.dart';
import 'package:pathospy/models/country.dart';
import 'package:pathospy/services/recent_country_service.dart';
import 'package:pathospy/widgets/transiton_route.dart';

class Recent extends StatefulWidget {
  const Recent({super.key});

  @override
  State<Recent> createState() => _RecentState();
}

class _RecentState extends State<Recent> {
  late Future<List<Country>> recentCountries;

  @override
  void initState() {
    // TODO: implement initState
    recentCountries = RecentCountriesManager.getRecentCountries();
    super.initState();
  }
Future<void> onCountryTap(Country country) async {
    RecentCountriesManager.addRecent(country);

    await Navigator.push(
        context,
        createRoute(
            DetailScreen(
              country: country,
            ),
            600));
  }
  // final recentCountries = RecentCountriesManager.recentCountries;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: FutureBuilder<List<Country>>(
          future:RecentCountriesManager.getRecentCountries(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator(color: whiteTheme,));
            }
            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }

            final recentCountries = snapshot.data ?? [];
            return ListView.builder(
                itemCount:recentCountries.length,
                itemBuilder: (context, index) {
                  if (index >= recentCountries.length) {
                    return const SizedBox.shrink();
                  }
                  final country = recentCountries[index];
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
                                    height: 26.h,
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
          }),
    );
  }
}
