import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';

class FollowingScreen extends StatelessWidget {
  const FollowingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: lightGreenThem,
        appBar: AppBar(
          backgroundColor: whiteTheme,
          elevation: 4,
          shadowColor: Colors.grey.withOpacity(0.5),
          title: Text(
            'I am following',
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
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Image.asset(
                'assets/images/p_icon.png',
                width: 18.w,
                height: 20.h,
              ),
            )
          ],
        ),
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: ListView.builder(
                itemCount: 8,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        // crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Stack(
                                children: [
                                  SizedBox(
                                    width: 39.w,
                                    height: 39.h,
                                    // color: Colors.amber,
                                  ),
                                  Positioned(
                                    bottom: 0.h,
                                    left: 0.w,
                                    child: Container(
                                      width: 36.w,
                                      height: 36.h,
                                      decoration: BoxDecoration(
                                        color: greenTheme,
                                        borderRadius:
                                            BorderRadius.circular(20.r),
                                      ),
                                      child: Icon(
                                        Icons.person,
                                        size: 22.sp,
                                      ),
                                    ),
                                  ),
                                  if (index == 1 || index == 3)
                                    Positioned(
                                      top: 0.h,
                                      right: 0.w,
                                      child: Container(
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
                                    ),
                                ],
                              ),
                              SizedBox(
                                width: 7.w,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Josh Hamadani',
                                    style: TextStyle(fontSize: 9.sp),
                                  ),
                                  Text(
                                    'hamadani@gmail.com',
                                    style: TextStyle(
                                      fontSize: 9.sp,
                                      color: const Color(0xff6C6C6C),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              width: 80.w,
                              height: 21.h,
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
                                'Un-follow',
                                style: TextStyle(fontSize: 9.sp),
                              ),
                            ),
                          )
                        ],
                      ),
                      const Divider(),
                    ],
                  );
                })),
      ),
    );
  }
}
