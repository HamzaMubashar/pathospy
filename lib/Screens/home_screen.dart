import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/chat_list_screen.dart';
import 'package:pathospy/Screens/detail_screen.dart';
import 'package:pathospy/Screens/search_screen.dart';
import 'package:pathospy/Screens/update_password_screen.dart';
import 'package:pathospy/models/country.dart';
import 'package:pathospy/services/auth_service.dart';
import 'package:pathospy/services/recent_country_service.dart';
import 'package:pathospy/services/saved_country_service.dart';
import 'package:pathospy/services/user_service.dart';
import '../widgets/transiton_route.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List items = [0, 1];
  String username = '';
  String email = '';
  bool isLoading = true;
  // String profileImageUrl = '';
  bool _isProfileVisible = false;
  late Future<List<Country>> recentCountries;
  late Future<List<Country>> savecountry;

  bool isSaved = false;

  @override
  void initState() {
    // TODO: implement initState
    recentCountries = RecentCountriesManager.getRecentCountries();
    super.initState();
    getUserData();
    checkIfSave;
  }

  Future<void> checkIfSave(Country country) async {
    final saved = await SavedCountryService().isCountrySaved(country);
    setState(() {
      isSaved = saved;
    });
  }

  void _toggleProfileVisibility() {
    setState(() {
      _isProfileVisible = !_isProfileVisible;
    });
  }

  Future<void> getUserData() async {
    String uid = authServices.value.currentUser!.uid;
    var data = await userService.value.getUserData(uid: uid);

    if (data != null) {
      setState(() {
        username = data['username'] ?? '';
        email = data['email'] ?? '';
        // profileImageUrl = data['profileImageUrl'] ?? '';
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'User data not found',
            style: TextStyle(color: Colors.black),
          ),
          backgroundColor: lightGreenThem,
        ),
      );
    }
  }

  void logout() async {
    try {
      await authServices.value.logout();
    } on FirebaseException catch (e) {
      print(e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: const Color(0xffE9FFD3),
          width: 430.w,
          height: 935.h,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.only(
                    left: 20.w, right: 20.w, top: 40.h, bottom: 35.h),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hey, $username',
                              style: TextStyle(fontSize: 20.sp),
                            ),
                            Text(
                              'Your #1 safety app for business and pleasure',
                              style: TextStyle(fontSize: 11.sp),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: _toggleProfileVisibility,
                          child: Hero(
                            tag: 'profileCard',
                            child: Container(
                              width: 56.w,
                              height: 56.h,
                              decoration: BoxDecoration(
                                color: whiteTheme,
                                borderRadius: BorderRadius.circular(30.r),
                              ),
                              child: Icon(
                                Icons.person,
                                size: 55.sp,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 48.h,
                    ),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .push(createRoute(const SearchScreen(), 700));
                          },
                          child: Hero(
                            tag: 'searchBar',
                            flightShuttleBuilder: (flightContext,
                                animation,
                                flightDirection,
                                fromHeroContext,
                                toHeroContext) {
                              return ScaleTransition(
                                scale: animation.drive(
                                    Tween(begin: 1.0, end: 1.05).chain(
                                        CurveTween(curve: Curves.easeInOut))),
                                child: fromHeroContext.widget,
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.only(left: 15.w, right: 5.w),
                              width: 335.w,
                              height: 45.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14.r),
                                color: whiteTheme,
                                boxShadow: [
                                  BoxShadow(
                                    color: pinkTheme.withOpacity(0.15),
                                    spreadRadius: 2,
                                    blurRadius: 5,
                                  )
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Where are you going?',
                                    style: TextStyle(
                                        fontSize: 14.sp, color: pinkTheme),
                                  ),
                                  Container(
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
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 5.w,
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                createRoute(
                                    ChatsListScreen(
                                      currentUserName: username,
                                    ),
                                    666));
                          },
                          child: Container(
                            padding: EdgeInsets.zero,
                            width: 45.w,
                            height: 45.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: whiteTheme,
                              borderRadius: BorderRadius.circular(14.r),
                              boxShadow: [
                                BoxShadow(
                                  color: pinkTheme.withOpacity(0.15),
                                  spreadRadius: 2,
                                  blurRadius: 5,
                                ),
                              ],
                            ),
                            child: Stack(
                              children: [
                                SizedBox(
                                  width: 17.w,
                                  height: 24.h,
                                ),
                                Positioned(
                                    bottom: 0.h,
                                    left: 0.w,
                                    child: Icon(
                                      Icons.message_outlined,
                                      color: greenTheme,
                                      size: 18.sp,
                                    )),
                                Positioned(
                                  right: 0.w,
                                  top: 0.h,
                                  child: Container(
                                    width: 6.w,
                                    height: 6.h,
                                    decoration: BoxDecoration(
                                      color: pinkTheme,
                                      borderRadius: BorderRadius.circular(6.r),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Text(
                    'Recent Searches',
                    style: TextStyle(fontSize: 12.sp),
                  ),
                ),
              ),
              SizedBox(
                height: 8.h,
              ),
              SizedBox(
                height: 397.h,
                child: FutureBuilder(
                    future: recentCountries,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                            child: CircularProgressIndicator(
                          color: Colors.grey,
                        ));
                      }
                      if (snapshot.hasError) {
                        return Center(child: Text("Error: ${snapshot.error}"));
                      }
                      final recentCountries = snapshot.data ?? [];
                      return ListView.builder(
                        padding: EdgeInsets.only(left: 20.w, right: 10.w),
                        scrollDirection: Axis.horizontal,
                        itemCount: recentCountries.length,
                        itemBuilder: (context, index) {
                          final country = recentCountries[index];
                          return Row(
                            children: [
                              Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(23.r),
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            createRoute(
                                                DetailScreen(
                                                  country: country,
                                                ),
                                                600));
                                        setState(() {});
                                      },
                                      child: Image.asset(
                                        'assets/images/switzerland_1.jpg',
                                        width: 290.w,
                                        height: 397.h,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    right: 20.w,
                                    top: 20.h,
                                    child: Column(
                                      children: [
                                        GestureDetector(
                                          onTap: () async {
                                            if (isSaved) {
                                              await SavedCountryService()
                                                  .unSaveCountry(country);
                                            } else {
                                              await SavedCountryService()
                                                  .saveCountry(country);
                                            }

                                            setState(() {
                                              isSaved = !isSaved;
                                            });
                                          },
                                          child: Container(
                                            width: 30.w,
                                            height: 30.h,
                                            decoration: BoxDecoration(
                                              color: whiteTheme,
                                              borderRadius:
                                                  BorderRadius.circular(9.r),
                                            ),
                                            child: isSaved
                                                ? Icon(
                                                    Icons.bookmark,
                                                    size: 18.sp,
                                                    color: pinkTheme,
                                                  )
                                                : Icon(
                                                    Icons.bookmark_outline,
                                                    size: 18.sp,
                                                    color: pinkTheme,
                                                  ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 3.h,
                                        ),
                                        GestureDetector(
                                          onTap: () {},
                                          child: Container(
                                            width: 30.w,
                                            height: 30.h,
                                            decoration: BoxDecoration(
                                              color: whiteTheme,
                                              borderRadius:
                                                  BorderRadius.circular(9.r),
                                            ),
                                            child: UnconstrainedBox(
                                              child: Image.asset(
                                                'assets/images/plane_icon.png',
                                                width: 15.w,
                                                height: 15.h,
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 3.h,
                                        ),
                                        GestureDetector(
                                          onTap: () {},
                                          child: Container(
                                            width: 30.w,
                                            height: 30.h,
                                            decoration: BoxDecoration(
                                              color: whiteTheme,
                                              borderRadius:
                                                  BorderRadius.circular(9.r),
                                            ),
                                            child: UnconstrainedBox(
                                              child: Image.asset(
                                                'assets/images/plus_icon.png',
                                                width: 26.w,
                                                height: 24.h,
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 3.h,
                                        ),
                                        GestureDetector(
                                          onTap: () {},
                                          child: Container(
                                            width: 30.w,
                                            height: 30.h,
                                            decoration: BoxDecoration(
                                              color: whiteTheme,
                                              borderRadius:
                                                  BorderRadius.circular(9.r),
                                            ),
                                            child: UnconstrainedBox(
                                              child: Image.asset(
                                                'assets/images/like_icon.png',
                                                width: 15.w,
                                                height: 15.h,
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 3.h,
                                        ),
                                        GestureDetector(
                                          onTap: () {},
                                          child: Container(
                                            width: 30.w,
                                            height: 30.h,
                                            decoration: BoxDecoration(
                                              color: whiteTheme,
                                              borderRadius:
                                                  BorderRadius.circular(9.r),
                                            ),
                                            child: UnconstrainedBox(
                                              child: Image.asset(
                                                'assets/images/glasses_icon.png',
                                                width: 16.w,
                                                height: 10.h,
                                                color: pinkTheme,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 10.h,
                                    child: Column(
                                      children: [
                                        GestureDetector(
                                          behavior: HitTestBehavior.opaque,
                                          onTap: () {
                                            Navigator.push(
                                                context,
                                                createRoute(
                                                    DetailScreen(
                                                      country: country,
                                                    ),
                                                    600));
                                            setState(() {});
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 20),
                                            width: 291.w,
                                            height: 31.h,
                                            color:
                                                Colors.black.withOpacity(0.6),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    ClipRRect(
                                                      borderRadius:
                                                          BorderRadiusGeometry
                                                              .circular(41.r),
                                                      child: Image.network(
                                                        country.flag,
                                                        width: 24.w,
                                                        height: 24.h,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 6.w,
                                                    ),
                                                    Text(
                                                      country.name,
                                                      style: TextStyle(
                                                        fontSize: 16.sp,
                                                        color: whiteTheme,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Container(
                                                  width: 24.w,
                                                  height: 24.h,
                                                  decoration: BoxDecoration(
                                                    color: greenTheme,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15.r),
                                                  ),
                                                  child: Icon(
                                                    Icons
                                                        .arrow_forward_outlined,
                                                    size: 17.sp,
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 10.h, horizontal: 20.w),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  StreamBuilder<int>(
                                                    stream:
                                                        SavedCountryService()
                                                            .getCountryViews(
                                                                country.name),
                                                    builder:
                                                        (context, snapshot) {
                                                      final totalViews =
                                                          snapshot.data ?? 0;
                                                      return Container(
                                                        alignment:
                                                            Alignment.center,
                                                        width: 40.w,
                                                        height: 24.h,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: whiteTheme,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      12.r),
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Icon(
                                                              Icons
                                                                  .remove_red_eye_outlined,
                                                              color: pinkTheme,
                                                              size: 12.sp,
                                                            ),
                                                            SizedBox(
                                                              width: 2.w,
                                                            ),
                                                            Text(
                                                              '$totalViews',
                                                              style: TextStyle(
                                                                  fontSize:
                                                                      10.sp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                            )
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                  SizedBox(
                                                    width: 2.w,
                                                  ),
                                                  StreamBuilder<int>(
                                                    stream:
                                                        SavedCountryService()
                                                            .getHelpulCountries(
                                                                country.name),
                                                    builder:
                                                        (context, snapshot) {
                                                      final totalhelpful =
                                                          snapshot.data ?? 0;
                                                      return Container(
                                                        alignment:
                                                            Alignment.center,
                                                        width: 40.w,
                                                        height: 24.h,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: whiteTheme,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      12.r),
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Image.asset(
                                                              'assets/images/like_icon.png',
                                                              width: 10,
                                                              height: 10.h,
                                                            ),
                                                            SizedBox(
                                                              width: 2.w,
                                                            ),
                                                            Text(
                                                              '$totalhelpful',
                                                              style: TextStyle(
                                                                fontSize: 10.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                width: 32.w,
                                              ),
                                              Stack(
                                                children: [
                                                  SizedBox(
                                                    width: 140.w,
                                                    height: 24.h,
                                                  ),
                                                  Positioned(
                                                    right: 100,
                                                    child: Container(
                                                      width: 24.w,
                                                      height: 24.h,
                                                      decoration: BoxDecoration(
                                                        color: whiteTheme,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15.r),
                                                        border: Border.all(
                                                            width: 1,
                                                            color:
                                                                Colors.black),
                                                      ),
                                                      child: Icon(
                                                        Icons.person,
                                                        size: 22.sp,
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    right: 85,
                                                    child: Container(
                                                      width: 24.w,
                                                      height: 24.h,
                                                      decoration: BoxDecoration(
                                                        color: whiteTheme,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15.r),
                                                        border: Border.all(
                                                            width: 1,
                                                            color:
                                                                Colors.black),
                                                      ),
                                                      child: Icon(
                                                        Icons.person,
                                                        size: 22.sp,
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    right: 70,
                                                    child: Container(
                                                      width: 24.w,
                                                      height: 24.h,
                                                      decoration: BoxDecoration(
                                                        color: whiteTheme,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15.r),
                                                        border: Border.all(
                                                            width: 1,
                                                            color:
                                                                Colors.black),
                                                      ),
                                                      child: Icon(
                                                        Icons.person,
                                                        size: 22.sp,
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    right: 55,
                                                    child: Container(
                                                      width: 24.w,
                                                      height: 24.h,
                                                      decoration: BoxDecoration(
                                                        color: whiteTheme,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15.r),
                                                        border: Border.all(
                                                            width: 1,
                                                            color:
                                                                Colors.black),
                                                      ),
                                                      child: Icon(
                                                        Icons.person,
                                                        size: 22.sp,
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    right: 40,
                                                    child: Container(
                                                      width: 24.w,
                                                      height: 24.h,
                                                      decoration: BoxDecoration(
                                                        color: whiteTheme,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15.r),
                                                        border: Border.all(
                                                            width: 1,
                                                            color:
                                                                Colors.black),
                                                      ),
                                                      child: Icon(
                                                        Icons.person,
                                                        size: 22.sp,
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    right: 25,
                                                    child: Container(
                                                      width: 24.w,
                                                      height: 24.h,
                                                      decoration: BoxDecoration(
                                                        color: whiteTheme,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(15.r),
                                                        border: Border.all(
                                                            width: 1,
                                                            color:
                                                                Colors.black),
                                                      ),
                                                      child: Icon(
                                                        Icons.person,
                                                        size: 22.sp,
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    right: 0,
                                                    child: Container(
                                                      width: 35.w,
                                                      height: 24.h,
                                                      decoration: BoxDecoration(
                                                        color: whiteTheme,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12.r),
                                                      ),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          Text(
                                                            '+9',
                                                            style: TextStyle(
                                                                fontSize:
                                                                    10.sp),
                                                          ),
                                                          SizedBox(
                                                            width: 2.w,
                                                          ),
                                                          Image.asset(
                                                            'assets/images/edit_icon.png',
                                                            width: 12.w,
                                                            height: 12.h,
                                                            color: pinkTheme,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(width: 10.w),
                            ],
                          );
                        },
                      );
                    }),
              ),
              SizedBox(
                height: 45.h,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20.r),
                          child: UnconstrainedBox(
                            child: Image.asset(
                              'assets/images/e_book.png',
                              width: 100.w,
                              height: 100.h,
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                        Text(
                          'E-Book',
                          style: TextStyle(fontSize: 11.sp),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Column(
                      children: [
                        Image.asset(
                          'assets/images/iata.png',
                          width: 100.w,
                          height: 100.h,
                        ),
                        Text(
                          'IATA',
                          style: TextStyle(fontSize: 11.sp),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Column(
                      children: [
                        Image.asset(
                          'assets/images/tips.png',
                          width: 100.w,
                          height: 100.h,
                        ),
                        Text(
                          'Tips',
                          style: TextStyle(fontSize: 11.sp),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Column(
                      children: [
                        Image.asset(
                          'assets/images/currency.png',
                          width: 100.w,
                          height: 100.h,
                        ),
                        Text(
                          'Currency',
                          style: TextStyle(fontSize: 11.sp),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (Widget chlid, Animation<double> animation) {
            return FadeTransition(
              opacity: animation,
              child: chlid,
            );
          },
          child: _isProfileVisible
              ? Positioned.fill(
                  child: Container(
                    color: Colors.black.withOpacity(0.9),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: 40.h, horizontal: 20.w),
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              width: 56.w,
                              height: 56.h,
                              decoration: BoxDecoration(
                                color: whiteTheme,
                                borderRadius: BorderRadius.circular(30.r),
                              ),
                              child: Icon(
                                Icons.person,
                                size: 55.sp,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.close,
                                color: whiteTheme,
                                size: 17.sp,
                              ),
                              SizedBox(
                                width: 5.w,
                              ),
                              GestureDetector(
                                onTap: _toggleProfileVisibility,
                                child: Text(
                                  'Close window',
                                  style: TextStyle(
                                      fontSize: 12.sp, color: whiteTheme),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Container(
                            width: 390.w,
                            height: 347.h,
                            padding: EdgeInsets.symmetric(
                                vertical: 15.h, horizontal: 20.w),
                            decoration: BoxDecoration(
                              color: whiteTheme,
                              borderRadius: BorderRadius.circular(23.r),
                            ),
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Profile',
                                    style: TextStyle(fontSize: 15.sp),
                                  ),
                                  SizedBox(
                                    height: 18.h,
                                  ),
                                  GestureDetector(
                                    onTap: () {},
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              width: 18.w,
                                              height: 18.h,
                                              decoration: BoxDecoration(
                                                color: whiteTheme,
                                                borderRadius:
                                                    BorderRadius.circular(30.r),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black
                                                        .withOpacity(0.15),
                                                    spreadRadius: 1,
                                                    blurRadius: 2,
                                                  )
                                                ],
                                              ),
                                              child: Icon(
                                                Icons.person,
                                                size: 14.sp,
                                              ),
                                            ),
                                            SizedBox(
                                              width: 12.w,
                                            ),
                                            Text(
                                              'Profile Image',
                                              style: TextStyle(fontSize: 11.sp),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              'Edit',
                                              style: TextStyle(fontSize: 11.sp),
                                            ),
                                            SizedBox(
                                              width: 12.w,
                                            ),
                                            Icon(
                                              Icons.arrow_forward_ios,
                                              color: pinkTheme,
                                              size: 14.sp,
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  const Divider(),
                                  GestureDetector(
                                    onTap: () {},
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Image.asset(
                                              'assets/images/email_icon.png',
                                              width: 12.w,
                                              height: 12.h,
                                              color: const Color(0xff707070),
                                            ),
                                            SizedBox(
                                              width: 12.w,
                                            ),
                                            Text(
                                              email,
                                              style: TextStyle(fontSize: 11.sp),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              'Change',
                                              style: TextStyle(fontSize: 11.sp),
                                            ),
                                            SizedBox(
                                              width: 12.w,
                                            ),
                                            Icon(
                                              Icons.arrow_forward_ios,
                                              color: pinkTheme,
                                              size: 14.sp,
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  const Divider(),
                                  GestureDetector(
                                    onTap: () {},
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            Navigator.push(
                                                context,
                                                createRoute(
                                                    UpdatePasswordScreen(),
                                                    600));
                                          },
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                'assets/images/password_icon.png',
                                                width: 12.w,
                                                height: 12.h,
                                                color: const Color(0xff707070),
                                              ),
                                              SizedBox(
                                                width: 15.w,
                                              ),
                                              Text(
                                                '*******',
                                                style:
                                                    TextStyle(fontSize: 11.sp),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              'Change',
                                              style: TextStyle(fontSize: 11.sp),
                                            ),
                                            SizedBox(
                                              width: 12.w,
                                            ),
                                            Icon(
                                              Icons.arrow_forward_ios,
                                              color: pinkTheme,
                                              size: 14.sp,
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  const Divider(),
                                  GestureDetector(
                                    onTap: () {
                                      logout();
                                    },
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          'assets/images/logout_icon.png',
                                          width: 12.w,
                                          height: 12.h,
                                        ),
                                        SizedBox(
                                          width: 15.w,
                                        ),
                                        Text(
                                          'Logout',
                                          style: TextStyle(fontSize: 11.sp),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Divider(),
                                  GestureDetector(
                                    onTap: () {},
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Row(
                                          children: [
                                            Image.asset(
                                              'assets/images/verified_icon.png',
                                              width: 15.w,
                                              height: 15.h,
                                            ),
                                            SizedBox(
                                              width: 12.w,
                                            ),
                                            Text(
                                              'Verified Profile',
                                              style: TextStyle(fontSize: 11.sp),
                                            ),
                                          ],
                                        ),
                                        Icon(
                                          Icons.arrow_forward_ios,
                                          color: pinkTheme,
                                          size: 14.sp,
                                        )
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 17.h,
                                  ),
                                  Text(
                                    'My Contributions',
                                    style: TextStyle(fontSize: 15.sp),
                                  ),
                                  SizedBox(
                                    height: 17.h,
                                  ),
                                  GestureDetector(
                                    onTap: () {},
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Places you found “helpful”',
                                          style: TextStyle(fontSize: 11.sp),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              'View',
                                              style: TextStyle(fontSize: 11.sp),
                                            ),
                                            SizedBox(
                                              width: 12.w,
                                            ),
                                            Icon(
                                              Icons.arrow_forward_ios,
                                              color: pinkTheme,
                                              size: 14.sp,
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  const Divider(),
                                  GestureDetector(
                                    onTap: () {},
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      // crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Your posted “experiences”',
                                          style: TextStyle(fontSize: 11.sp),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              'View',
                                              style: TextStyle(fontSize: 11.sp),
                                            ),
                                            SizedBox(
                                              width: 12.w,
                                            ),
                                            Icon(
                                              Icons.arrow_forward_ios,
                                              color: pinkTheme,
                                              size: 14.sp,
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : const SizedBox(),
        ),
      ],
    );
  }
}
