import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';

class ShopAreas extends StatelessWidget {
  const ShopAreas({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Name:',
                          style: TextStyle(fontSize: 9.sp),
                        ),
                        Text(
                          'City:',
                          style: TextStyle(fontSize: 9.sp),
                        ),
                        Text(
                          'Area:',
                          style: TextStyle(fontSize: 9.sp),
                        ),
                        Text(
                          'Distance:',
                          style: TextStyle(fontSize: 9.sp),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Fribourg Centre',
                          style: TextStyle(fontSize: 9.sp),
                        ),
                        Text(
                          'Fribourg',
                          style: TextStyle(fontSize: 9.sp),
                        ),
                        Text(
                          'Av. de la Gare 10',
                          style: TextStyle(fontSize: 9.sp),
                        ),
                        Row(
                          children: [
                            Text(
                              '13 KM',
                              style: TextStyle(fontSize: 9.sp),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Container(
                              width: 28.w,
                              height: 14.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: whiteTheme,
                                border: Border.all(width: 1, color: greenTheme),
                                borderRadius: BorderRadius.circular(5.r),
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.grey.withOpacity(0.4),
                                      spreadRadius: 1,
                                      blurRadius: 4)
                                ],
                              ),
                              child: Text(
                                'km',
                                style: TextStyle(fontSize: 9.sp),
                              ),
                            ),
                            SizedBox(
                              width: 5.w,
                            ),
                            Container(
                              width: 28.w,
                              height: 14.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: whiteTheme,
                                // border: Border.all(width: 1, color: greenTheme),
                                borderRadius: BorderRadius.circular(5.r),
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.grey.withOpacity(0.4),
                                      spreadRadius: 1,
                                      blurRadius: 4)
                                ],
                              ),
                              child: Text(
                                'Mi',
                                style: TextStyle(fontSize: 9.sp),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {},
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/location_icon.png',
                        width: 16.w,
                        height: 16.h,
                      ),
                      Text(
                        'Directions',
                        style: TextStyle(fontSize: 9.sp),
                      ),
                    ],
                  ),
                )
              ],
            ),
            const Divider(),
          ],
        ),
      ),
    );
  }
}
