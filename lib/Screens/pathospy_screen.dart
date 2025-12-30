import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';

class PathospyScreen extends StatelessWidget {
  const PathospyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/mary_blake_img.png',
            width: 430.w,
            height: 935.h,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: EdgeInsets.only(
                top: 40.h, left: 20.w, right: 20.w, bottom: 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(
                        Icons.arrow_back,
                        color: greenTheme,
                        size: 22.sp,
                      ),
                    ),
                    SizedBox(
                      width: 120.w,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/p_icon.png',
                          width: 21.w,
                          height: 25.h,
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        Text(
                          'athospy',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: greenTheme,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 100.h,
                ),
                Image.asset(
                  'assets/images/mary_blake.png',
                  width: 251.w,
                  height: 186.h,
                ),
                SizedBox(
                  height: 35.h,
                ),
                Row(
                  children: [
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: Image.asset(
                            'assets/images/fb_icon.png',
                            width: 31.w,
                            height: 31.h,
                          ),
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Image.asset(
                            'assets/images/x_icon.png',
                            width: 31.w,
                            height: 31.h,
                          ),
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Image.asset(
                            'assets/images/insta_icon.png',
                            width: 31.w,
                            height: 31.h,
                          ),
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Image.asset(
                            'assets/images/in_icon.png',
                            width: 31.w,
                            height: 31.h,
                          ),
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Image.asset(
                            'assets/images/youtube_icon.png',
                            width: 31.w,
                            height: 31.h,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 5.w,
                    ),
                    Image.asset(
                      'assets/images/follow_me.png',
                      width: 15.w,
                      height: 140.h,
                    ),
                  ],
                ),
                SizedBox(
                  height: 50.h,
                ),
                Text(
                  'Mary Blake is a Clinical Research Associate (CRA) and MPH with a specialization in auditing research studies. She is known as one of modern technology’s brightest minds. With a background in Infectious Disease in Global Health and Microbiology, she brings extensive knowledge to the field of MediTech. Mary’s expertise in Public Health, Oncology, Immunology, Diabetes, and Epidemic causing Pathogens has caught the attention of world leaders. She is currently pursuing a Doctoral Degree in Public Health Policy and is actively involved in launching a revolutionary patient central portal called PR by ECOSITE. Mary is also the founder of Blake Inc., offering investment opportunities and Health Insurance services to support small business owners and double minorities in the tech industry. Her advocacy for public health has led her to speak at conferences, participate in medical missions, and drive healthcare policy reforms. Mary is dedicated to empowering women in tech and has developed the PathoSpy app to simplify travel planning and promote wellness.',
                  style: TextStyle(
                    fontSize: 9.sp,
                    color: whiteTheme,
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'Read more at www.blakeinc365.com',
                      style: TextStyle(
                        fontSize: 9.sp,
                        color: whiteTheme,
                      ),
                    ),
                    SizedBox(
                      width: 40.w,
                    ),
                    Container(
                      width: 19.w,
                      height: 19.h,
                      margin: EdgeInsets.only(right: 20.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        color: greenTheme,
                      ),
                      child: Icon(
                        Icons.arrow_forward,
                        size: 14.sp,
                        color: Colors.black,
                      ),
                    )
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    ));
  }
}
