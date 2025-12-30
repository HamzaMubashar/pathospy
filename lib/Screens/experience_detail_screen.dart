import 'package:flutter/material.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Screens/experience_images_screen.dart';
import 'package:pathospy/services/saved_country_service.dart';
import 'package:pathospy/widgets/custom_popup.dart';
import 'package:pathospy/widgets/transiton_route.dart';
// import 'package:pathospy/widgets/custom_popup.dart';

class ExperienceDetailScreen extends StatefulWidget {
  final List<String> imagesUrl;
  ExperienceDetailScreen(
      {required this.imagesUrl, required this.experience, super.key});
  Map<String, dynamic> experience;
  @override
  State<ExperienceDetailScreen> createState() => _ExperienceDetailScreenState();
}

class _ExperienceDetailScreenState extends State<ExperienceDetailScreen> {
  List<String> images = [];

  @override
  void initState() {
    images = widget.imagesUrl;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final exp = widget.experience;
    return SafeArea(
      child: Scaffold(
        backgroundColor: lightGreenThem,
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  Stack(
                    children: [
                      SizedBox(
                        height: 240.h,
                        child: ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemCount: 5,
                          itemBuilder: (context, index) {
                            return Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      createRoute(
                                        ExperienceImagesScreen(
                                          tappedIndex: index,
                                          imageUrl: images,
                                        ),
                                        600,
                                      ),
                                    );
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(7.r),
                                    child: Image.asset(
                                      images[index],
                                      width: 81.w,
                                      height: 240.h,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 6.2.w,
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      Positioned(
                        top: 20.h,
                        left: 20.w,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            width: 34.w,
                            height: 34.h,
                            decoration: BoxDecoration(
                              color: pinkTheme,
                              borderRadius: BorderRadius.circular(9.r),
                            ),
                            child: UnconstrainedBox(
                              child: Container(
                                width: 19.w,
                                height: 19.h,
                                decoration: BoxDecoration(
                                  color: whiteTheme,
                                  borderRadius: BorderRadius.circular(15.r),
                                ),
                                child: Icon(
                                  Icons.arrow_back,
                                  color: pinkTheme,
                                  size: 15.sp,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 39.w,
                              height: 39.h,
                              decoration: BoxDecoration(
                                color: greenTheme,
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: Icon(
                                Icons.person,
                                size: 22.sp,
                              ),
                            ),
                            SizedBox(
                              width: 6.w,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      exp['name'],
                                      style: TextStyle(fontSize: 11.sp),
                                    ),
                                    SizedBox(
                                      width: 20.w,
                                    ),
                                    Container(
                                      width: 17.w,
                                      height: 17.h,
                                      decoration: BoxDecoration(
                                        color: const Color(0xff1BB2F5),
                                        borderRadius:
                                            BorderRadius.circular(10.r),
                                      ),
                                      child: Icon(
                                        Icons.check,
                                        size: 11.sp,
                                        color: whiteTheme,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  exp['email'],
                                  style: TextStyle(
                                    fontSize: 9.sp,
                                    color: const Color(0xff6C6C6C),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () {},
                                  child: Container(
                                    margin: EdgeInsets.only(left: 2.w),
                                    width: 31.w,
                                    height: 31.h,
                                    decoration: BoxDecoration(
                                      color: whiteTheme,
                                      borderRadius: BorderRadius.circular(20.r),
                                      boxShadow: [
                                        BoxShadow(
                                            color: Colors.grey.withOpacity(0.4),
                                            spreadRadius: 1,
                                            blurRadius: 3)
                                      ],
                                    ),
                                    child: Icon(
                                      Icons.phone_outlined,
                                      size: 17.sp,
                                      color: pinkTheme,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 8.w,
                                ),
                                GestureDetector(
                                  onTap: () {},
                                  child: Container(
                                    width: 31.w,
                                    height: 31.h,
                                    decoration: BoxDecoration(
                                      color: whiteTheme,
                                      borderRadius: BorderRadius.circular(20.r),
                                      boxShadow: [
                                        BoxShadow(
                                            color: Colors.grey.withOpacity(0.4),
                                            spreadRadius: 1,
                                            blurRadius: 3)
                                      ],
                                    ),
                                    child: UnconstrainedBox(
                                      child: Image.asset(
                                        'assets/images/whatsapp_icon.png',
                                        width: 17.w,
                                        height: 17.h,
                                        color: pinkTheme,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 8.w,
                                ),
                                GestureDetector(
                                  onTap: () {},
                                  child: Container(
                                    width: 52.w,
                                    height: 31.h,
                                    margin: EdgeInsets.only(right: 2.w),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: whiteTheme,
                                      borderRadius: BorderRadius.circular(7.r),
                                      boxShadow: [
                                        BoxShadow(
                                            color: Colors.grey.withOpacity(0.4),
                                            spreadRadius: 1,
                                            blurRadius: 3)
                                      ],
                                    ),
                                    child: Text(
                                      'Follow',
                                      style: TextStyle(fontSize: 9.sp),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 430.w,
                    height: 40.h,
                    color: whiteTheme,
                    padding: EdgeInsets.only(left: 20.w, right: 10.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(25.r),
                              child: Image.network(
                                exp['countryIcon'],
                                width: 22.w,
                                height: 22.h,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(
                              width: 3.w,
                            ),
                            Text(
                              exp['country'],
                              style: TextStyle(
                                fontSize: 9.sp,
                              ),
                            ),
                            SizedBox(
                              width: 20.w,
                            ),
                            StreamBuilder<int>(
                              stream: SavedCountryService()
                                  .getCountryViews(exp['country']),
                              builder: (context, snapshot) {
                                final totalViews = snapshot.data ?? 0;
                                return Container(
                                  width: 80.w,
                                  height: 24.h,
                                  decoration: BoxDecoration(
                                    color: whiteTheme,
                                    borderRadius: BorderRadius.circular(15.r),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.grey.withOpacity(0.4),
                                          spreadRadius: 1,
                                          blurRadius: 4)
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.remove_red_eye_outlined,
                                        color: pinkTheme,
                                        size: 16.sp,
                                      ),
                                      SizedBox(
                                        width: 2.w,
                                      ),
                                      Text(
                                        '$totalViews',
                                        style: TextStyle(
                                            fontSize: 9.sp,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        width: 2.w,
                                      ),
                                      Text(
                                        'Views',
                                        style: TextStyle(
                                          fontSize: 9.sp,
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              },
                            ),
                            SizedBox(
                              width: 5.w,
                            ),
                            StreamBuilder<int>(
                              stream: SavedCountryService()
                                  .getHelpulCountries(exp['country']),
                              builder: (context, snapshot) {
                                final totalhelpful = snapshot.data ?? 0;
                                return Container(
                                  width: 120.w,
                                  height: 24.h,
                                  decoration: BoxDecoration(
                                    color: whiteTheme,
                                    borderRadius: BorderRadius.circular(15.r),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.grey.withOpacity(0.4),
                                          spreadRadius: 1,
                                          blurRadius: 4)
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        'assets/images/like_icon.png',
                                        width: 12.w,
                                        height: 12.h,
                                      ),
                                      SizedBox(
                                        width: 2.w,
                                      ),
                                      Text(
                                        '$totalhelpful',
                                        style: TextStyle(
                                            fontSize: 9.sp,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        width: 4.w,
                                      ),
                                      Text(
                                        'Find it helpful',
                                        style: TextStyle(
                                          fontSize: 9.sp,
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () {
                            showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return CustomPopup();
                                });
                          },
                          child: const Icon(
                            Icons.more_vert,
                          ),
                        )
                      ],
                    ),
                  ),
                  Container(
                    height: 560.h,
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                    child: SingleChildScrollView(
                      child: Text(
                        exp['storyexperience'],
                        style: TextStyle(fontSize: 11.sp),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 0.h,
              child: Container(
                width: 430.w,
                height: 96.h,
                color: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  children: [
                    Container(
                      width: 85.w,
                      height: 35.h,
                      decoration: BoxDecoration(
                        color: whiteTheme,
                        borderRadius: BorderRadius.circular(17.r),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              spreadRadius: 1,
                              blurRadius: 4)
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/like_icon.png',
                            width: 15.w,
                            height: 15.h,
                          ),
                          SizedBox(
                            width: 5.w,
                          ),
                          Text(
                            'Helpful',
                            style: TextStyle(
                              fontSize: 9.sp,
                              color: const Color(0xff7B7B7B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 5.w,
                    ),
                    Container(
                      width: 105.w,
                      height: 35.h,
                      decoration: BoxDecoration(
                        color: whiteTheme,
                        borderRadius: BorderRadius.circular(17.r),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              spreadRadius: 1,
                              blurRadius: 4)
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.favorite_outline,
                            size: 18.sp,
                            color: greenTheme,
                          ),
                          SizedBox(
                            width: 5.w,
                          ),
                          Text(
                            'Add to like',
                            style: TextStyle(
                              fontSize: 9.sp,
                              color: const Color(0xff7B7B7B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 5.w,
                    ),
                    Container(
                      width: 35.w,
                      height: 35.h,
                      decoration: BoxDecoration(
                        color: whiteTheme,
                        borderRadius: BorderRadius.circular(17.r),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              spreadRadius: 1,
                              blurRadius: 4)
                        ],
                      ),
                      child: UnconstrainedBox(
                        child: Image.asset(
                          'assets/images/dislike_icon.png',
                          width: 15.w,
                          height: 15.h,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
