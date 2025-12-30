import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/models/country.dart';

class Safety extends StatelessWidget {

  final Country country;
  Safety({super.key, required this.country});
  final List<String> imgUrl = [
    'assets/images/pathogens_icon.png',
    'assets/images/pharmaceutical _icon.png',
    'assets/images/regulation_icon.png',
    'assets/images/bioSafety_icon.png',
  ];
  final List<String> title = [
    'Pathogens',
    'Pharmaceutical Products',
    'Regulation & Policies',
    'BioSafety Application',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: 430.w,
            height: 42.h,
            margin: EdgeInsets.only(top: 15.h),
            color: Colors.grey.withOpacity(0.15),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset(
                      'assets/images/pd_icon.png',
                      width: 15.w,
                      height: 18.h,
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Text(
                      'Police Helpline',
                      style: TextStyle(fontSize: 9.sp),
                    ),
                  ],
                ),
                Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      alignment: Alignment.centerRight,
                      width: 66.w,
                      height: 28.h,
                      decoration: BoxDecoration(
                        color: whiteTheme,
                        borderRadius: BorderRadius.circular(12.r),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              spreadRadius: 1,
                              blurRadius: 4)
                        ],
                      ),
                      child: Text(
                        country.policeHelpline,
                        style: TextStyle(fontSize: 9.sp),
                      ),
                    ),
                    Container(
                      width: 28.w,
                      height: 28.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        color: whiteTheme,
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              spreadRadius: 1,
                              blurRadius: 4)
                        ],
                      ),
                      child: Icon(
                        Icons.phone_outlined,
                        color: greenTheme,
                        size: 15.sp,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 5.h,
          ),
          Container(
            width: 430.w,
            height: 42.h,
            color: Colors.grey.withOpacity(0.15),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            alignment: Alignment.centerLeft,
            child: Text(
              'Switzerland takes the No. ${country.safetyRank} spot for world\'s safest countries',
              style: TextStyle(fontSize: 9.sp),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
            child: Text(
             country.safetyDesc,
              style: TextStyle(fontSize: 9.sp),
            ),
          ),
          for (int i = 0; i < 4; i++)
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: 73.w,
              ),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              imgUrl[i],
                              width: 27.w,
                              height: 34.h,
                            ),
                            SizedBox(
                              width: 16.w,
                            ),
                            Text(
                              title[i],
                              style: TextStyle(fontSize: 9.sp),
                            ),
                          ],
                        ),
                        Icon(
                          Icons.arrow_forward,
                          size: 18.sp,
                        )
                      ],
                    ),
                  ),
                  Divider(
                    color: pinkTheme,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
