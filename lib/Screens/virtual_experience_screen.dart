import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/virtual_seacrh_screen.dart';
import 'package:pathospy/widgets/transiton_route.dart';

class VirtualExperienceScreen extends StatelessWidget {
  const VirtualExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: whiteTheme,
          elevation: 4.0,
          shadowColor: Colors.grey.withOpacity(0.5),
          title: Text(
            'Virtual Experience',
            style: TextStyle(
              fontSize: 12.sp,
              color: greenTheme,
            ),
          ),
          automaticallyImplyLeading: false,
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
        body: Stack(
          children: [
            Image.asset(
              'assets/images/virtual_tour.png',
              width: 430.w,
              height: 820.h,
              fit: BoxFit.fill,
            ),
            Positioned(
              top: 20.h,
              right: 20.w,
              child: Column(
                children: [
                  SizedBox(
                    width: 70.w,
                    child: ListView.builder(
                      itemCount: 5,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return Container(
                          width: 70.w,
                          height: 70.h,
                          margin: EdgeInsets.only(bottom: 5.h),
                          decoration: BoxDecoration(
                            color: whiteTheme,
                            borderRadius: BorderRadius.circular(12.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(1),
                                spreadRadius: 3,
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12.r),
                            child: Image.asset(
                              'assets/images/switzerland_5.png',
                              width: 70.w,
                              height: 70,
                              fit: BoxFit.fill,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        createRoute(const VirtualSeacrhScreen(), 600),
                      );
                    },
                    child: Container(
                      width: 70.w,
                      height: 70.h,
                      decoration: BoxDecoration(
                        color: whiteTheme,
                        borderRadius: BorderRadius.circular(12.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.4),
                            spreadRadius: 1,
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: UnconstrainedBox(
                        child: Image.asset(
                          'assets/images/search_icon.png',
                          width: 32.w,
                          height: 32.h,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  Text(
                    'SEARCH',
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: const Color(0xff888888),
                    ),
                  )
                ],
              ),
            ),
            // Text(
            //   'VIRTUAL    TOUR',
            //   style: TextStyle(fontSize: 77.sp, color: Colors.black),
            // ),
            Positioned(
              left: 20.w,
              bottom: 160.h,
              child: Text(
                'VIRTUAL',
                style: TextStyle(
                  fontSize: 80.sp,
                ),
              ),
            ),
            Positioned(
              right: 20.w,
              bottom: 60.h,
              child: Text(
                'TOUR',
                style: TextStyle(
                  fontSize: 80.sp,
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Text(
                'LET US TAKE YOU PLACES',
                style: TextStyle(
                  fontSize: 20.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
