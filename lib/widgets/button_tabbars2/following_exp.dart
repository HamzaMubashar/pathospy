import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/following_screen.dart';
import 'package:pathospy/widgets/transiton_route.dart';

class FollowingExp extends StatelessWidget {
  FollowingExp({super.key});
  final List<String> imgUrl = [
    'assets/images/switzerland_6.png',
    'assets/images/switzerland_7.png',
    'assets/images/switzerland_6.png',
  ];
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'I am following',
                  style: TextStyle(
                    fontSize: 9.sp,
                  ),
                ),
                Stack(
                  children: [
                    SizedBox(
                      width: 295.w,
                      height: 24.h,
                    ),
                    Positioned(
                      right: 240,
                      child: Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: whiteTheme,
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(width: 1, color: Colors.black),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 22.sp,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 225,
                      child: Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: whiteTheme,
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(width: 1, color: Colors.black),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 22.sp,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 210,
                      child: Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: whiteTheme,
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(width: 1, color: Colors.black),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 22.sp,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 195,
                      child: Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: whiteTheme,
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(width: 1, color: Colors.black),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 22.sp,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 180,
                      child: Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: whiteTheme,
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(width: 1, color: Colors.black),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 22.sp,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 165,
                      child: Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: whiteTheme,
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(width: 1, color: Colors.black),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 22.sp,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 150,
                      child: Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: whiteTheme,
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(width: 1, color: Colors.black),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 22.sp,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 135,
                      child: Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: whiteTheme,
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(width: 1, color: Colors.black),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 22.sp,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 120,
                      child: Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: whiteTheme,
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(width: 1, color: Colors.black),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 22.sp,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 105,
                      child: Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: whiteTheme,
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(width: 1, color: Colors.black),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 22.sp,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            createRoute(const FollowingScreen(), 600),
                          );
                        },
                        child: Stack(
                          children: [
                            Container(
                              width: 126.w,
                              height: 24.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: whiteTheme,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Text(
                                '+9 See all',
                                style: TextStyle(fontSize: 10.sp),
                              ),
                            ),
                            Positioned(
                              right: 0,
                              child: Container(
                                width: 24.w,
                                height: 24.h,
                                margin: EdgeInsets.only(left: 2.w),
                                decoration: BoxDecoration(
                                  color: greenTheme,
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: Icon(
                                  Icons.arrow_forward,
                                  size: 15.sp,
                                  color: whiteTheme,
                                ),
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
          ),
          SizedBox(
            height: 30.h,
          ),
          Container(
            width: 390.w,
            height: 320.h,
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            margin: EdgeInsets.only(
              left: 5.w,
              right: 5.w,
            ),
            decoration: BoxDecoration(
              color: whiteTheme,
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: pinkTheme.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                ),
              ],
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 153.h,
                  child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(7.r),
                            child: Image.asset(
                              imgUrl[index],
                              width: 118.w,
                              height: 152.h,
                              fit: BoxFit.fill,
                            ),
                          ),
                          SizedBox(
                            width: 2.w,
                          ),
                        ],
                      );
                    },
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Row(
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
                        Text(
                          'James Moss',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 67.w,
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
                          'Following',
                          style: TextStyle(fontSize: 9.sp),
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 10.h,
                ),
                SizedBox(
                  width: 371.w,
                  height: 42.h,
                  child: SingleChildScrollView(
                    child: Text(
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vestibulum venenatis ex eu elit ultricies, sed fermentum mauris auctor. Quisque eget diam dictum, pharetra lacus sed, gravida elit. Donec in tortor semper, faucibus nulla ac, facilisis nulla. Aenean molestie ex tellus, id iaculis.',
                      style: TextStyle(
                        fontSize: 9.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        margin: EdgeInsets.only(left: 2.w),
                        width: 28.w,
                        height: 28.h,
                        decoration: BoxDecoration(
                          color: whiteTheme,
                          borderRadius: BorderRadius.circular(20.r),
                          boxShadow: [
                            BoxShadow(
                              color: greenTheme.withOpacity(0.6),
                              spreadRadius: 1,
                              blurRadius: 2,
                            )
                          ],
                        ),
                        child: Icon(
                          Icons.favorite_outline,
                          size: 19.sp,
                          color: greenTheme,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 5.w,
                    ),
                    Image.asset(
                      'assets/images/argentina_icon.png',
                      width: 22.w,
                      height: 22.h,
                    ),
                    SizedBox(
                      width: 5.w,
                    ),
                    Text(
                      'Argentina',
                      style: TextStyle(
                        fontSize: 9.sp,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
