import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/detail_screen.dart';
import 'package:pathospy/Screens/pathospy_screen.dart';
import 'package:pathospy/models/country.dart';
import 'package:pathospy/services/saved_country_service.dart';
import 'package:pathospy/widgets/transiton_route.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  Future<void> onCountryTap(Country country) async {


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
    return Scaffold(
      backgroundColor: pinkTheme,
      appBar: AppBar(
        backgroundColor: whiteTheme,
        elevation: 4,
        shadowColor: Colors.grey.withOpacity(0.5),
        title: Text(
          'Saved Countries',
          style: TextStyle(fontSize: 12.sp, color: pinkTheme),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  createRoute(const PathospyScreen(), 600),
                );
              },
              child: Image.asset(
                'assets/images/p_icon.png',
                width: 18.w,
                height: 20.h,
              ),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: FutureBuilder(
          future: SavedCountryService().getSavedCountries(),
          builder: (context,snapshot) {
             if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator(color: whiteTheme,));
            }
            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }

            final savedCountries = snapshot.data ?? [];

            return ListView.builder(

              itemCount: savedCountries.length,
              itemBuilder: (context, index) {
                final country= savedCountries[index];
                return Column(
                  children: [
                    Stack(
                      children: [
                        SizedBox(
                          width: 390.w,
                          height: 187.h,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(23.r),
                            child: GestureDetector(
                              onTap: () async{
                                onCountryTap(country);
                              },
                              child: Image.asset(
                                'assets/images/switzerland_1.jpg',
                                width: 301.w,
                                height: 397.h,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 20,
                          left: 20,
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {},
                                child: Container(
                                  width: 30.w,
                                  height: 30.h,
                                  decoration: BoxDecoration(
                                    color: whiteTheme,
                                    borderRadius: BorderRadius.circular(9.r),
                                  ),
                                  child: Icon(
                                    Icons.bookmark,
                                    size: 18.sp,
                                    color: pinkTheme,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 3.w,
                              ),
                              GestureDetector(
                                onTap: () {},
                                child: Container(
                                  width: 30.w,
                                  height: 30.h,
                                  decoration: BoxDecoration(
                                    color: whiteTheme,
                                    borderRadius: BorderRadius.circular(9.r),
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
                                width: 3.w,
                              ),
                              GestureDetector(
                                onTap: () {},
                                child: Container(
                                  width: 30.w,
                                  height: 30.h,
                                  decoration: BoxDecoration(
                                    color: whiteTheme,
                                    borderRadius: BorderRadius.circular(9.r),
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
                                width: 3.w,
                              ),
                              GestureDetector(
                                onTap: () {},
                                child: Container(
                                  width: 30.w,
                                  height: 30.h,
                                  decoration: BoxDecoration(
                                    color: whiteTheme,
                                    borderRadius: BorderRadius.circular(9.r),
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
                                width: 3.w,
                              ),
                              GestureDetector(
                                onTap: () {},
                                child: Container(
                                  width: 30.w,
                                  height: 30.h,
                                  decoration: BoxDecoration(
                                    color: whiteTheme,
                                    borderRadius: BorderRadius.circular(9.r),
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
                          bottom: 0,
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                width: 390.w,
                                height: 31.h,
                                color: Colors.black.withOpacity(0.6),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadiusGeometry.circular(41.r),
                                          child: Image.network(
                                            country.flag,
                                            width: 24.w,
                                            height: 24.h,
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
                                        borderRadius: BorderRadius.circular(15.r),
                                      ),
                                      child: Icon(
                                        Icons.arrow_forward_outlined,
                                        size: 17.sp,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 20),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          alignment: Alignment.center,
                                          width: 40.w,
                                          height: 24.h,
                                          decoration: BoxDecoration(
                                            color: whiteTheme,
                                            borderRadius:
                                                BorderRadius.circular(12.r),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.remove_red_eye_outlined,
                                                color: pinkTheme,
                                                size: 12.sp,
                                              ),
                                              SizedBox(
                                                width: 2.w,
                                              ),
                                              Text(
                                                '189',
                                                style: TextStyle(
                                                    fontSize: 10.sp,
                                                    fontWeight: FontWeight.bold),
                                              )
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          width: 2.w,
                                        ),
                                        Container(
                                          alignment: Alignment.center,
                                          width: 40.w,
                                          height: 24.h,
                                          decoration: BoxDecoration(
                                            color: whiteTheme,
                                            borderRadius:
                                                BorderRadius.circular(12.r),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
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
                                                '199',
                                                style: TextStyle(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      width: 120.w,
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
                                                  BorderRadius.circular(15.r),
                                              border: Border.all(
                                                  width: 1, color: Colors.black),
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
                                                  BorderRadius.circular(15.r),
                                              border: Border.all(
                                                  width: 1, color: Colors.black),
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
                                                  BorderRadius.circular(15.r),
                                              border: Border.all(
                                                  width: 1, color: Colors.black),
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
                                                  BorderRadius.circular(15.r),
                                              border: Border.all(
                                                  width: 1, color: Colors.black),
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
                                                  BorderRadius.circular(15.r),
                                              border: Border.all(
                                                  width: 1, color: Colors.black),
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
                                                  BorderRadius.circular(15.r),
                                              border: Border.all(
                                                  width: 1, color: Colors.black),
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
                                                    BorderRadius.circular(12.r),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    '+9',
                                                    style:
                                                        TextStyle(fontSize: 10.sp),
                                                  ),
                                                  SizedBox(
                                                    width: 2.w,
                                                  ),
                                                  Image.asset(
                                                    'assets/images/edit_icon.png',
                                                    width: 12.w,
                                                    height: 12.h,
                                                    color: pinkTheme,
                                                  )
                                                ],
                                              )),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10.h,
                    )
                  ],
                );
              },
            );
          }
        ),
      ),
    );
  }
}
