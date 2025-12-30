import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:pathospy/models/country.dart';
import 'package:pathospy/services/countries_service.dart';
import 'package:pathospy/widgets/button_tabbars/alphabetic.dart';
import 'package:pathospy/widgets/button_tabbars/most_helpful.dart';
import 'package:pathospy/widgets/button_tabbars/popular.dart';
import 'package:pathospy/widgets/button_tabbars/recent.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with TickerProviderStateMixin {
  TabController? _controller;

  final CountryService countryService = CountryService();
  List<Country> allCountries = [];
  List<Country> filteredCountries = [];
  String searchQuery = "";
  @override
  void initState() {
    super.initState();
    _controller = TabController(vsync: this, length: 4);
    loadCountries();
  }

  @override
  void dispose() {
    _controller!.dispose();
    super.dispose();
  }

  Future<void> loadCountries() async {
    final countries = await countryService.fetchCountries();
    countries.sort((a, b) => a.name.compareTo(b.name));
    setState(() {
      allCountries = countries;
      filteredCountries = countries;
    });
  }

  void filterCountries(String query) {
    setState(() {
      searchQuery = query;
      filteredCountries = allCountries
          .where((country) =>
              country.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: pinkTheme,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(
                  top: 37.h, bottom: 24.h, left: 20.w, right: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 20.w,
                      height: 20.h,
                      decoration: BoxDecoration(
                        color: whiteTheme,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Icon(
                        Icons.arrow_back,
                        size: 16.sp,
                        color: pinkTheme,
                      ),
                    ),
                  ),
                  Image.asset(
                    'assets/images/p_icon.png',
                    width: 20.w,
                    height: 22.h,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20.w,
              ),
              child: Hero(
                tag: 'searchBar',
                flightShuttleBuilder: (flightContext, animation,
                    flightDirection, fromHeroContext, toHeroContext) {
                  return ScaleTransition(
                    scale: animation.drive(Tween(begin: 1.05, end: 1.0)
                        .chain(CurveTween(curve: Curves.easeInOut))),
                    child: toHeroContext.widget,
                  );
                },
                child: Material(
                  color: Colors.transparent,
                  child: SizedBox(
                    width: 390.w,
                    height: 52.h,
                    child: TextFormField(
                      onChanged: filterCountries,
                      style: TextStyle(fontSize: 14.sp),
                      decoration: InputDecoration(
                        hintText: 'Where are you going?',
                        hintStyle: TextStyle(
                          fontSize: 14.sp,
                          color: pinkTheme,
                          height: 1.4.h,
                        ),
                        fillColor: whiteTheme,
                        filled: true,
                        suffixIcon: GestureDetector(
                          onTap: () {
                            filterCountries;
                          },
                          child: UnconstrainedBox(
                            child: Container(
                              width: 35.w,
                              height: 35.h,
                              decoration: BoxDecoration(
                                color: const Color(0xffFFF3FD),
                                borderRadius: BorderRadius.circular(14.r),
                              ),
                              child: UnconstrainedBox(
                                child: Image.asset(
                                  'assets/images/search_icon.png',
                                  width: 15.w,
                                  height: 15.h,
                                ),
                              ),
                            ),
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.all(
                            Radius.circular(14.r),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ButtonsTabBar(
                      controller: _controller,
                      width: 75.w,
                      height: 35.h,
                      contentCenter: true,
                      labelStyle:
                          TextStyle(color: Colors.black, fontSize: 9.sp),
                      unselectedLabelStyle:
                          TextStyle(color: Colors.black, fontSize: 9.sp),
                      backgroundColor: whiteTheme,
                      unselectedBackgroundColor: whiteTheme.withOpacity(0.7),
                      // center: true,
                      tabs: const [
                        Tab(
                          text: 'Alphabetic',
                        ),
                        Tab(
                          text: 'Recent',
                        ),
                        Tab(
                          text: 'Popular',
                        ),
                        Tab(
                          text: 'Most Helpful',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _controller,
                children: [
                  Alphabetic(
                    allCountries: allCountries,
                    filterCountries: filteredCountries,
                    query: searchQuery,
                  ),
                  Recent(),
                  Popular(),
                  const MostHelpful()
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
