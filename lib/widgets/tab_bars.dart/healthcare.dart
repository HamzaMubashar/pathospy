import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/models/country.dart';

class Healthcare extends StatelessWidget {
  const Healthcare({super.key, required this.country});
  final Country country;

  @override
  Widget build(BuildContext context) {
    return Column(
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
                    'assets/images/emg_icon.png',
                    width: 25.w,
                    height: 17.h,
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                  Text(
                    'Emergency Ambulance',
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
                      country.ambulanceHelpline,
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
        Container(
          width: 430.w,
          height: 42.h,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          alignment: Alignment.centerLeft,
          child: Text(
            'Estimated cost of Doctors visit is \$100',
            style: TextStyle(fontSize: 9.sp),
          ),
        ),
        Container(
          width: 430.w,
          height: 42.h,
          color: Colors.grey.withOpacity(0.15),
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          alignment: Alignment.centerLeft,
          child: Text(
            'WHO ranks it as ${country.healthcareRank}th overall in the world.',
            style: TextStyle(fontSize: 9.sp),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 20.w),
          child: Text(
            country.healthcareDesc,
            style: TextStyle(fontSize: 9.sp),
          ),
        )
      ],
    );
  }
}
