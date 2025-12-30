import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';

class CustomPop2 extends StatefulWidget {
  const CustomPop2({super.key});

  @override
  State<CustomPop2> createState() => _CustomPopupState();
}

class _CustomPopupState extends State<CustomPop2> {
  bool isPopUptaped = false;

  @override
  Widget build(BuildContext context) {
    return isPopUptaped
        ? Container()
        : Dialog(
            backgroundColor: Colors.transparent,
            alignment: Alignment(9.5.w, -0.55.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(9.r),
            ),
            child: UnconstrainedBox(
              child: Container(
                width: 140.w,
                height: 77.h,
                decoration: BoxDecoration(
                  color: whiteTheme,
                  borderRadius: BorderRadius.circular(9.r),
                  border: Border.all(width: 1, color: Colors.black),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      child: Text(
                        'Request a place',
                        style: TextStyle(fontSize: 9.sp),
                      ),
                      onTap: () {
                        setState(() {
                          isPopUptaped = true;
                        });
                        showModalBottomSheet(
                            isDismissible: false,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(60.r),
                                topRight: Radius.circular(60.r),
                              ),
                            ),
                            isScrollControlled: true,
                            context: context,
                            builder: (BuildContext context) {
                              return Padding(
                                padding: EdgeInsets.only(
                                  bottom: MediaQuery.of(context)
                                      .viewInsets
                                      .bottom, // Dynamic padding
                                ),
                                child: Container(
                                  width: 430.w,
                                  height: 380.h,
                                  padding: EdgeInsets.symmetric(
                                      vertical: 30.h, horizontal: 25.w),
                                  decoration: BoxDecoration(
                                    color: whiteTheme,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(60.r),
                                      topRight: Radius.circular(60.r),
                                    ),
                                  ),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                Navigator.of(context).pop();
                                                Navigator.of(context,
                                                        rootNavigator: true)
                                                    .pop();
                                              },
                                              child: Icon(
                                                Icons.arrow_back,
                                                size: 20.sp,
                                                color: pinkTheme,
                                              ),
                                            ),
                                            SizedBox(
                                              width: 110.w,
                                            ),
                                            Text(
                                              'Request a place',
                                              style: TextStyle(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w600),
                                            )
                                          ],
                                        ),
                                        SizedBox(
                                          height: 15.h,
                                        ),
                                        Text(
                                          'We will try our best to add this place',
                                          style: TextStyle(fontSize: 10.sp),
                                        ),
                                        SizedBox(
                                          height: 30.h,
                                        ),
                                        Container(
                                          width: 370.w,
                                          height: 160.h,
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 5.w),
                                          decoration: BoxDecoration(
                                            color: whiteTheme,
                                            borderRadius:
                                                BorderRadius.circular(9.r),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey
                                                    .withOpacity(0.2),
                                                spreadRadius: 1,
                                                blurRadius: 4,
                                              )
                                            ],
                                          ),
                                          child: TextField(
                                            maxLines: 8,
                                            style: TextStyle(fontSize: 10.sp),
                                            decoration: InputDecoration(
                                              hintText:
                                                  'Enter place name, country or other relevant details',
                                              hintStyle: TextStyle(
                                                fontSize: 10.sp,
                                                color: Colors.black,
                                                height: 1.4.h,
                                              ),
                                              fillColor: whiteTheme,
                                              filled: true,
                                              border: OutlineInputBorder(
                                                borderSide: BorderSide.none,
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(9.r),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 30.h,
                                        ),
                                        Container(
                                          width: 370.w,
                                          height: 50.h,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: const Color(0xff919191)
                                                .withOpacity(0.10),
                                            borderRadius:
                                                BorderRadius.circular(9.r),
                                          ),
                                          child: Text(
                                            'Send request',
                                            style: TextStyle(
                                                fontSize: 14.sp,
                                                color: greenTheme),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            });
                      },
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: const Divider(),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isPopUptaped = true;
                        });
                        showModalBottomSheet(
                            isDismissible: false,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(60.r),
                                topRight: Radius.circular(60.r),
                              ),
                            ),
                            isScrollControlled: true,
                            context: context,
                            builder: (BuildContext context) {
                              return Padding(
                                padding: EdgeInsets.only(
                                  bottom: MediaQuery.of(context)
                                      .viewInsets
                                      .bottom, // Dynamic padding
                                ),
                                child: Container(
                                  width: 430.w,
                                  height: 380.h,
                                  padding: EdgeInsets.symmetric(
                                      vertical: 30.h, horizontal: 25.w),
                                  decoration: BoxDecoration(
                                    color: whiteTheme,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(60.r),
                                      topRight: Radius.circular(60.r),
                                    ),
                                  ),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                Navigator.of(context).pop();
                                                Navigator.of(context,
                                                        rootNavigator: true)
                                                    .pop();
                                              },
                                              child: Icon(
                                                Icons.arrow_back,
                                                size: 20.sp,
                                                color: pinkTheme,
                                              ),
                                            ),
                                            SizedBox(
                                              width: 110.w,
                                            ),
                                            Text(
                                              'Help us improve',
                                              style: TextStyle(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w600),
                                            )
                                          ],
                                        ),
                                        SizedBox(
                                          height: 15.h,
                                        ),
                                        Text(
                                          'Your feedback is extremely important to us',
                                          style: TextStyle(fontSize: 10.sp),
                                        ),
                                        SizedBox(
                                          height: 30.h,
                                        ),
                                        Container(
                                          width: 370.w,
                                          height: 160.h,
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 5.w),
                                          decoration: BoxDecoration(
                                            color: whiteTheme,
                                            borderRadius:
                                                BorderRadius.circular(9.r),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey
                                                    .withOpacity(0.2),
                                                spreadRadius: 1,
                                                blurRadius: 4,
                                              )
                                            ],
                                          ),
                                          child: TextField(
                                            maxLines: 8,
                                            style: TextStyle(fontSize: 10.sp),
                                            decoration: InputDecoration(
                                              hintText: 'Type here',
                                              hintStyle: TextStyle(
                                                fontSize: 10.sp,
                                                color: Colors.black,
                                                height: 1.4.h,
                                              ),
                                              fillColor: whiteTheme,
                                              filled: true,
                                              border: OutlineInputBorder(
                                                borderSide: BorderSide.none,
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(9.r),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 30.h,
                                        ),
                                        Container(
                                          width: 370.w,
                                          height: 50.h,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: const Color(0xff919191)
                                                .withOpacity(0.10),
                                            borderRadius:
                                                BorderRadius.circular(9.r),
                                          ),
                                          child: Text(
                                            'Send suggestion',
                                            style: TextStyle(
                                                fontSize: 14.sp,
                                                color: greenTheme),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            });
                      },
                      child: Text(
                        'Help us Improve',
                        style: TextStyle(fontSize: 9.sp),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
  }
}
