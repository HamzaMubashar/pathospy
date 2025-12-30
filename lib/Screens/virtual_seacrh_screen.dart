import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/map_screen.dart';
import 'package:pathospy/widgets/custom_popUp2.dart';

class VirtualSeacrhScreen extends StatelessWidget {
  const VirtualSeacrhScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: whiteTheme,
          elevation: 4,
          shadowColor: Colors.grey.withOpacity(0.5),
          title: Text(
            'Virtual Experience',
            style: TextStyle(
              fontSize: 12.sp,
              color: greenTheme,
            ),
          ),
          automaticallyImplyLeading: false,
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back,
              color: greenTheme,
              size: 22.sp,
            ),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  Container(
                    width: 17.w,
                    height: 17.h,
                    decoration: BoxDecoration(
                      color: whiteTheme,
                      borderRadius: BorderRadius.circular(15.r),
                      boxShadow: [
                        BoxShadow(
                            color: greenTheme.withOpacity(0.5),
                            spreadRadius: 1,
                            blurRadius: 4)
                      ],
                    ),
                    child: Icon(
                      Icons.question_mark,
                      size: 12.sp,
                      color: greenTheme,
                    ),
                  ),
                  SizedBox(
                    width: 10.sp,
                  ),
                  Text(
                    'Help',
                    style: TextStyle(fontSize: 11.sp),
                  )
                ],
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  Image.asset(
                    'assets/images/virtual_tour.png',
                    width: 430.w,
                    height: 870.h,
                    fit: BoxFit.fill,
                  ),
                  Positioned(
                    top: 20.h,
                    left: 30.w,
                    right: 30.w,
                    child: Column(
                      children: [
                        Material(
                          color: Colors.transparent,
                          child: Container(
                            width: 369.w,
                            height: 45.h,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.4),
                                  spreadRadius: 3,
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                            child: TextFormField(
                              maxLines: 1,
                              style: TextStyle(fontSize: 11.sp),
                              decoration: InputDecoration(
                                hintText: 'Search place',
                                hintStyle: TextStyle(
                                  fontSize: 11.sp,
                                  color: const Color(0xff888888),
                                  height: 1.4.h,
                                ),
                                fillColor: whiteTheme,
                                filled: true,
                                suffixIcon: GestureDetector(
                                  onTap: () {},
                                  child: UnconstrainedBox(
                                    child: Image.asset(
                                      'assets/images/search_icon.png',
                                      width: 19.w,
                                      height: 19.h,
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
                        SizedBox(
                          height: 40.h,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(13.r),
                                      child: Image.asset(
                                        'assets/images/switzerland_5.png',
                                        width: 180.w,
                                        height: 247.h,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    Container(
                                      width: 180.w,
                                      height: 45.h,
                                      alignment: Alignment.centerLeft,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.w,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.8),
                                        borderRadius:
                                            BorderRadius.circular(13.r),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                'Rome',
                                                style: TextStyle(
                                                    fontSize: 11.sp,
                                                    color: whiteTheme),
                                              ),
                                              Text(
                                                'Capital Italy',
                                                style: TextStyle(
                                                    fontSize: 8.sp,
                                                    color: whiteTheme),
                                              )
                                            ],
                                          ),
                                          Image.asset(
                                            'assets/images/arrow_forward_icon.png',
                                            width: 10.w,
                                            height: 10.h,
                                          )
                                        ],
                                      ),
                                    ),
                                    Positioned(
                                      right: 10.w,
                                      bottom: 10.h,
                                      child: Container(
                                        width: 24.w,
                                        height: 24.h,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              width: 1, color: Colors.black),
                                          borderRadius:
                                              BorderRadius.circular(15.r),
                                          color: pinkTheme,
                                        ),
                                        child: UnconstrainedBox(
                                          child: Image.asset(
                                            'assets/images/glasses_icon.png',
                                            width: 16.w,
                                            height: 10.h,
                                            color: whiteTheme,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(13.r),
                                      child: Image.asset(
                                        'assets/images/switzerland_2.png',
                                        width: 180.w,
                                        height: 247.h,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    Container(
                                      width: 180.w,
                                      height: 45.h,
                                      alignment: Alignment.centerLeft,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.w,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.8),
                                        borderRadius:
                                            BorderRadius.circular(13.r),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                'Niagara Falls',
                                                style: TextStyle(
                                                    fontSize: 11.sp,
                                                    color: whiteTheme),
                                              ),
                                              Text(
                                                'Waterfall in North America',
                                                style: TextStyle(
                                                    fontSize: 8.sp,
                                                    color: whiteTheme),
                                              )
                                            ],
                                          ),
                                          Image.asset(
                                            'assets/images/clock_icon.png',
                                            width: 12.w,
                                            height: 12.h,
                                            color: pinkTheme,
                                          )
                                        ],
                                      ),
                                    ),
                                    Positioned(
                                      right: 10.w,
                                      left: 10.w,
                                      bottom: 10.h,
                                      child: Container(
                                        width: 160.w,
                                        height: 24.h,
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10.w),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            width: 1,
                                            color: Colors.black,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.r),
                                          color: const Color(0xffFFF3FD),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Notify when available',
                                              style: TextStyle(
                                                fontSize: 8.sp,
                                              ),
                                            ),
                                            Image.asset(
                                              'assets/images/notify_icon.png',
                                              width: 10.w,
                                              height: 12.h,
                                              color: pinkTheme,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(
                              width: 8.h,
                            ),
                            Column(
                              children: [
                                Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const MapScreen(),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        width: 130.w,
                                        height: 45.h,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14.r),
                                          color: const Color(0xffFFF3FD),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  pinkTheme.withOpacity(0.17),
                                              spreadRadius: 3,
                                              blurRadius: 8,
                                            )
                                          ],
                                        ),
                                        child: Text(
                                          'Switch to world map',
                                          style: TextStyle(
                                              fontSize: 8.sp, color: pinkTheme),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return CustomPop2();
                                            });
                                      },
                                      child: Container(
                                        width: 45.w,
                                        height: 45.h,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14.r),
                                          color: whiteTheme,
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.4),
                                              spreadRadius: 1,
                                              blurRadius: 4,
                                            ),
                                          ],
                                        ),
                                        child: UnconstrainedBox(
                                          child: Image.asset(
                                            'assets/images/3_dots_icon.png',
                                            width: 5.w,
                                            height: 20.h,
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(13.r),
                                      child: Image.asset(
                                        'assets/images/switzerland_7.png',
                                        width: 180.w,
                                        height: 247.h,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    Container(
                                      width: 180.w,
                                      height: 45.h,
                                      alignment: Alignment.centerLeft,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.w,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.8),
                                        borderRadius:
                                            BorderRadius.circular(13.r),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                'Eiffel Tower',
                                                style: TextStyle(
                                                    fontSize: 11.sp,
                                                    color: whiteTheme),
                                              ),
                                              Text(
                                                'Paris, France',
                                                style: TextStyle(
                                                    fontSize: 8.sp,
                                                    color: whiteTheme),
                                              )
                                            ],
                                          ),
                                          Image.asset(
                                            'assets/images/arrow_forward_icon.png',
                                            width: 10.w,
                                            height: 10.h,
                                          )
                                        ],
                                      ),
                                    ),
                                    Positioned(
                                      right: 10.w,
                                      bottom: 10.h,
                                      child: Container(
                                        width: 24.w,
                                        height: 24.h,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              width: 1, color: Colors.black),
                                          borderRadius:
                                              BorderRadius.circular(15.r),
                                          color: pinkTheme,
                                        ),
                                        child: UnconstrainedBox(
                                          child: Image.asset(
                                            'assets/images/glasses_icon.png',
                                            width: 16.w,
                                            height: 10.h,
                                            color: whiteTheme,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(13.r),
                                      child: Image.asset(
                                        'assets/images/switzerland_2.png',
                                        width: 180.w,
                                        height: 247.h,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    Container(
                                      width: 180.w,
                                      height: 45.h,
                                      alignment: Alignment.centerLeft,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.w,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.8),
                                        borderRadius:
                                            BorderRadius.circular(13.r),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                'Niagara Falls',
                                                style: TextStyle(
                                                    fontSize: 11.sp,
                                                    color: whiteTheme),
                                              ),
                                              Text(
                                                'Waterfall in North America',
                                                style: TextStyle(
                                                    fontSize: 8.sp,
                                                    color: whiteTheme),
                                              )
                                            ],
                                          ),
                                          Image.asset(
                                            'assets/images/clock_icon.png',
                                            width: 12.w,
                                            height: 12.h,
                                            color: pinkTheme,
                                          )
                                        ],
                                      ),
                                    ),
                                    Positioned(
                                      right: 10.w,
                                      left: 10.w,
                                      bottom: 10.h,
                                      child: Container(
                                        width: 160.w,
                                        height: 55.h,
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10.w, vertical: 5.h),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            width: 1,
                                            color: Colors.black,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.r),
                                          color: whiteTheme,
                                        ),
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    Container(
                                                      width: 13.w,
                                                      height: 13.h,
                                                      decoration: BoxDecoration(
                                                        color: greenTheme,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10.r),
                                                      ),
                                                      child: Icon(
                                                        Icons.check,
                                                        size: 10.sp,
                                                        color: whiteTheme,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 3.w,
                                                    ),
                                                    Text(
                                                      'Notification activated ',
                                                      style: TextStyle(
                                                        fontSize: 7.sp,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Image.asset(
                                                  'assets/images/notify_icon.png',
                                                  width: 10.w,
                                                  height: 12.h,
                                                  color: greenTheme,
                                                )
                                              ],
                                            ),
                                            SizedBox(
                                              height: 3.h,
                                            ),
                                            Text(
                                              'You will receive a push notification once this becomes available.',
                                              style: TextStyle(
                                                fontSize: 6.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
