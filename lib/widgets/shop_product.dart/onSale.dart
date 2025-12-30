import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';

class Onsale extends StatelessWidget {
  const Onsale({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'On Sale',
                  style: TextStyle(fontSize: 11.sp),
                ),
                Text(
                  '30% off',
                  style: TextStyle(fontSize: 11.sp, color: pinkTheme),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          SizedBox(
            height: 590.h,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 2,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Container(
                      width: 290.w,
                      height: 129.h,
                      margin: EdgeInsets.only(
                        right: 10.w,
                        left: 10.w,
                        top: 5.h,
                        bottom: 5.h,
                      ),
                      padding:
                          EdgeInsets.symmetric(vertical: 5.h, horizontal: 5.w),
                      decoration: BoxDecoration(
                        color: index.isOdd
                            ? const Color(0xffF7FDF2)
                            : lightGreenThem,
                        borderRadius: BorderRadius.circular(14.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.4),
                            spreadRadius: 1,
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14.r),
                            child: Image.asset(
                              'assets/images/medkit.png',
                              width: 77.w,
                              height: 119.h,
                              fit: BoxFit.fill,
                            ),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Oral Care',
                                style: TextStyle(
                                  fontSize: 10.sp,
                                ),
                              ),
                              SizedBox(
                                height: 5.h,
                              ),
                              SizedBox(
                                width: 186.w,
                                height: 60.h,
                                child: Text(
                                  maxLines: 4,
                                  overflow: TextOverflow.ellipsis,
                                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed doLorem ipsum dolor sit amet, consectetur adipiscing elit, sed do',
                                  style: TextStyle(
                                    fontSize: 9.sp,
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '\$30',
                                    style: TextStyle(
                                      fontSize: 10.sp,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 25.w,
                                  ),
                                  Container(
                                    width: 28.w,
                                    height: 28.h,
                                    decoration: BoxDecoration(
                                      color: greenTheme,
                                      borderRadius: BorderRadius.circular(15.r),
                                      border: Border.all(
                                          width: 1, color: Colors.black),
                                    ),
                                    child: Icon(
                                      Icons.favorite,
                                      color: whiteTheme,
                                      size: 15.sp,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  Stack(
                                    children: [
                                      SizedBox(
                                        width: 106.w,
                                        height: 28.h,
                                      ),
                                      Positioned(
                                        top: 2.h,
                                        child: Container(
                                          width: 106.w,
                                          height: 24.h,
                                          padding: EdgeInsets.only(left: 30.w),
                                          alignment: Alignment.centerLeft,
                                          decoration: BoxDecoration(
                                            color: Colors.black,
                                            borderRadius:
                                                BorderRadius.circular(12.r),
                                          ),
                                          child: Text(
                                            index == 1
                                                ? 'Added'
                                                : 'Add to cart',
                                            style: TextStyle(
                                                fontSize: 9.sp,
                                                color: whiteTheme),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 28.w,
                                        height: 28.h,
                                        decoration: BoxDecoration(
                                          color: pinkTheme,
                                          borderRadius:
                                              BorderRadius.circular(20.r),
                                          border: Border.all(
                                            width: 1.5,
                                            color: Colors.black,
                                          ),
                                        ),
                                        child: UnconstrainedBox(
                                          child: Image.asset(
                                            'assets/images/cart_icon.png',
                                            width: 12.w,
                                            height: 12.h,
                                            color: whiteTheme,
                                          ),
                                        ),
                                      ),
                                      if (index == 1)
                                        Positioned(
                                          right: 0,
                                          top: 2,
                                          child: Container(
                                              width: 24.w,
                                              height: 24.h,
                                              decoration: BoxDecoration(
                                                color: greenTheme,
                                                borderRadius:
                                                    BorderRadius.circular(20.r),
                                                border: Border.all(
                                                    width: 1.5,
                                                    color: Colors.black),
                                              ),
                                              child: Icon(
                                                Icons.check,
                                                color: whiteTheme,
                                                size: 15.sp,
                                              )),
                                        ),
                                    ],
                                  ),
                                ],
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                    // SizedBox(
                    //   height: 10.h,
                    // )
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
