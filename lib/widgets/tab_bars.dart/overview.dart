import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/models/country.dart';
import 'package:pathospy/widgets/calculator.dart';

class Overview extends StatelessWidget {
  final Country country;
  const Overview({super.key,required this.country});

  String getCurrencyName(Map<String, dynamic> currencies) {
  if (currencies.isEmpty) return "Unknown";
  final firstKey = currencies.keys.first;
  final currency = currencies[firstKey];
  if (currency is Map<String, dynamic>) {
    return "${currency['name']} (${currency['symbol'] ?? ''})";
  } else if (currency is String) {
    return currency; // just return the string if it's not a map
  } else {
    return "Unknown";
  }
}
 
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(top: 15.h),
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          width: 430.w,
          height: 42.h,
          color: Colors.grey.withOpacity(0.15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/motto_icon.png',
                width: 15.w,
                height: 15.h,
              ),
              SizedBox(
                width: 5.w,
              ),
              Text(
                'Motto:',
                style: TextStyle(fontSize: 9.sp),
              ),
              SizedBox(
                width: 42.w,
              ),
               Text(
                    country.motto,
                    style: TextStyle(fontSize: 9.sp),
                  ),
            ],
          ),
        ),
        Container(
          width: 430.w,
          height: 42.h,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/images/anthem_icon.png',
                    width: 15.w,
                    height: 15.h,
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  Text(
                    'Anthem:',
                    style: TextStyle(fontSize: 9.sp),
                  ),
                  SizedBox(
                    width: 34.w,
                  ),
                  Text(
                    country.anthem,
                    style: TextStyle(fontSize: 9.sp),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {},
                child: Image.asset(
                  'assets/images/yt_icon.png',
                  width: 20.w,
                  height: 15.h,
                ),
              ),
            ],
          ),
        ),
        Container(
          color: Colors.grey.withOpacity(0.15),
          width: 430.w,
          height: 42.h,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            children: [
              Image.asset(
                'assets/images/star_icon.png',
                width: 15.w,
                height: 15.h,
              ),
              SizedBox(
                width: 5.w,
              ),
              Text(
                'Capital:',
                style: TextStyle(fontSize: 9.sp),
              ),
              SizedBox(
                width: 38.w,
              ),
              Text(
                country.capital,
                style: TextStyle(fontSize: 9.sp),
              ),
            ],
          ),
        ),
        Container(
          width: 430.w,
          height: 42.h,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            children: [
              Image.asset(
                'assets/images/profile_icon.png',
                width: 15.w,
                height: 15.h,
                color: greenTheme,
              ),
              SizedBox(
                width: 5.w,
              ),
              Text(
               'President',
                style: TextStyle(fontSize: 9.sp),
              ),
              SizedBox(
                width: 29.w,
              ),
             country.president.isEmpty ? Text('Unknown',  style: TextStyle(fontSize: 9.sp),): Text(
              country.president,
                style: TextStyle(fontSize: 9.sp),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            showModalBottomSheet(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(60.r),
                    topRight: Radius.circular(60.r),
                  ),
                ),
                scrollControlDisabledMaxHeightRatio: 1,
                context: context,
                builder: (BuildContext context) {
                  return Calculator();
                });
          },
          child: Container(
            width: 430.w,
            height: 42.h,
            color: Colors.grey.withOpacity(0.15),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset(
                      'assets/images/currency_icon.png',
                      width: 15.w,
                      height: 15.h,
                    ),
                    SizedBox(
                      width: 5.w,
                    ),
                    Text(
                      'Currency:',
                      style: TextStyle(fontSize: 9.sp),
                    ),
                    SizedBox(
                      width: 30.w,
                    ),
                    Text(
                     getCurrencyName(country.currencies),
                      style: TextStyle(fontSize: 9.sp),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      alignment: Alignment.center,
                      width: 54.w,
                      height: 24.h,
                      decoration: BoxDecoration(
                        color: whiteTheme,
                        borderRadius: BorderRadius.circular(5.r),
                        boxShadow: [
                          BoxShadow(
                            color: pinkTheme.withOpacity(0.15),
                            spreadRadius: 1,
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Text(
                        '1 ${country.currencies.keys.first}',
                        style: TextStyle(fontSize: 9.r),
                      ),
                    ),
                    SizedBox(
                      width: 8.w,
                    ),
                    Text(
                      '=',
                      style: TextStyle(fontSize: 12.r),
                    ),
                    SizedBox(
                      width: 8.w,
                    ),
                    Container(
                      alignment: Alignment.center,
                      width: 54.w,
                      height: 24.h,
                      decoration: BoxDecoration(
                        color: whiteTheme,
                        borderRadius: BorderRadius.circular(5.r),
                        boxShadow: [
                          BoxShadow(
                            color: pinkTheme.withOpacity(0.15),
                            spreadRadius: 1,
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Text(
                        '307 Pkr',
                        style: TextStyle(fontSize: 9.r),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
        Container(
          width: 430.w,
          height: 42.h,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            children: [
              Image.asset(
                'assets/images/population_icon.png',
                width: 15.w,
                height: 15.h,
              ),
              SizedBox(
                width: 5.w,
              ),
              Text(
                'Population:',
                style: TextStyle(fontSize: 9.sp),
              ),
              SizedBox(
                width: 23.w,
              ),
              Text(
                country.population.toString(),
                style: TextStyle(fontSize: 9.sp),
              ),
            ],
          ),
        ),
        Container(
          width: 430.w,
          height: 42.h,
          color: Colors.grey.withOpacity(0.15),
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Image.asset(
                  'assets/images/clock_icon.png',
                  width: 15.w,
                  height: 15.h,
                ),
                SizedBox(
                  width: 5.w,
                ),
                Text(
                  'Time Zone:',
                  style: TextStyle(fontSize: 9.sp),
                ),
                SizedBox(
                  width: 23.w,
                ),
                Text(
                 country.timezones.toString(),
                  style: TextStyle(fontSize: 9.sp),
                ),
              ],
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          width: 430.w,
          height: 42.h,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/language_icon.png',
                width: 15.w,
                height: 15.h,
              ),
              SizedBox(
                width: 5.w,
              ),
              Text(
                'Language:',
                style: TextStyle(fontSize: 9.sp),
              ),
              SizedBox(
                width: 27.w,
              ),
              Text(
                country.languages.values.join(','),
                style: TextStyle(fontSize: 9.sp),
              )
            ],
          ),
        ),
      ],
    );
  }
}
