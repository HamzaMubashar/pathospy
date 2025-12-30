import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';

class WhatsNew extends StatelessWidget {
  const WhatsNew({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
                left: 20.w, right: 20.w, top: 15.h, bottom: 5.h),
            child: Text(
              'This Month',
              style: TextStyle(fontSize: 9.sp),
            ),
          ),
          for (int i = 1; i <= 2; i++)
            Container(
              width: 430,
              height: 73.h,
              color:
                  i.isEven ? Colors.transparent : Colors.grey.withOpacity(0.15),
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6.r),
                        child: Image.asset(
                          'assets/images/heli.png',
                          width: 63.w,
                          height: 63.h,
                        ),
                      ),
                      SizedBox(
                        width: 8.w,
                      ),
                      SizedBox(
                        width: 259.w,
                        height: 50.h,
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Three killed after helicopter crashes in Swiss Alps',
                                style: TextStyle(
                                  fontSize: 8.sp,
                                ),
                              ),
                              SizedBox(
                                height: 5.h,
                              ),
                              Text(
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                'Three people have been killed and three others injured after a helicopter crashed while dropping off skiers on the Petit Combin mountain in the Swiss Alps.',
                                style: TextStyle(
                                  fontSize: 9.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Icon(
                      Icons.open_in_new,
                      color: pinkTheme,
                    ),
                  ),
                ],
              ),
            ),
          Padding(
            padding: EdgeInsets.only(
                left: 20.w, right: 20.w, top: 10.h, bottom: 5.h),
            child: Text(
              'Last Month',
              style: TextStyle(fontSize: 9.sp),
            ),
          ),
        ],
      ),
    );
  }
}
