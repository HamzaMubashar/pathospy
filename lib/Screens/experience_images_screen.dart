import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';

class ExperienceImagesScreen extends StatefulWidget {
  final int tappedIndex;
  final List<String> imageUrl;
  const ExperienceImagesScreen(
      {required this.tappedIndex, required this.imageUrl, super.key});

  @override
  State<ExperienceImagesScreen> createState() => _ExperienceImagesScreenState();
}

class _ExperienceImagesScreenState extends State<ExperienceImagesScreen> {
  int? currentIndex;

  List<String> images = [];

  @override
  void initState() {
    currentIndex = widget.tappedIndex;
    images = widget.imageUrl;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            if (currentIndex == 0)
              Image.asset(
                images[currentIndex!],
                width: 430.w,
                height: 935.h,
                fit: BoxFit.fill,
              ),
            if (currentIndex == 1)
              Image.asset(
                images[currentIndex!],
                width: 430.w,
                height: 935.h,
                fit: BoxFit.fill,
              ),
            if (currentIndex == 2)
              Image.asset(
                images[currentIndex!],
                width: 430.w,
                height: 935.h,
                fit: BoxFit.fill,
              ),
            if (currentIndex == 3)
              Image.asset(
                images[currentIndex!],
                width: 430.w,
                height: 935.h,
                fit: BoxFit.fill,
              ),
            if (currentIndex == 4)
              Image.asset(
                images[currentIndex!],
                width: 430.w,
                height: 935.h,
                fit: BoxFit.fill,
              ),
            Positioned(
              top: 20.h,
              left: 20.w,
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  width: 34.w,
                  height: 34.h,
                  decoration: BoxDecoration(
                    color: pinkTheme,
                    borderRadius: BorderRadius.circular(9.r),
                  ),
                  child: UnconstrainedBox(
                    child: Container(
                      width: 19.w,
                      height: 19.h,
                      decoration: BoxDecoration(
                        color: whiteTheme,
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      child: Icon(
                        Icons.arrow_back,
                        color: pinkTheme,
                        size: 15.sp,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 10.w,
              top: 300.h,
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        currentIndex = 1;
                      });
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(7.r),
                      child: Image.asset(
                        images[1],
                        width: 81.w,
                        height: 81.h,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        currentIndex = 2;
                      });
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(7.r),
                      child: Image.asset(
                        images[2],
                        width: 81.w,
                        height: 81.h,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        currentIndex = 3;
                      });
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(7.r),
                      child: Image.asset(
                        images[3],
                        width: 81.w,
                        height: 81.h,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        currentIndex = 4;
                      });
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(7.r),
                      child: Image.asset(
                        images[4],
                        width: 81.w,
                        height: 81.h,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
