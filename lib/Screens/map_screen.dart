import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: whiteTheme,
          elevation: 4,
          shadowColor: Colors.grey.withOpacity(0.5),
          title: Text(
            'Virtual Experience',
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
        body: const Center(
          child: Text('World Map'),
        ),
      ),
    );
  }
}
