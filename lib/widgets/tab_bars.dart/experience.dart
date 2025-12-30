import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/experience_detail_screen.dart';
import 'package:pathospy/Screens/experience_screen.dart';
import 'package:pathospy/Screens/main_screen.dart';
import 'package:pathospy/models/country.dart';
import 'package:pathospy/services/experience_service.dart';
import 'package:pathospy/widgets/transiton_route.dart';

class Experience extends StatefulWidget {
  Experience({super.key, required this.country});
  Country country;
  @override
  State<Experience> createState() => _ExperienceState();
}

class _ExperienceState extends State<Experience> {
  
  List items = [
    0,
    1,
    2,
    3,
  ];
  List<String> imgUrl = [
    'assets/images/switzerland_6.png',
    'assets/images/switzerland_7.png',
    'assets/images/switzerland_6.png',
    'assets/images/switzerland_7.png',
    'assets/images/switzerland_6.png',
  ];
 

 
  @override
  Widget build(BuildContext context) {
    final country = widget.country;
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 5.h,
          ),
          StreamBuilder<QuerySnapshot>(
              stream:
                  experienceService.value.getCountryExperiences(country),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No experiences yet."));
                }
                if(snapshot.hasError){
                  return const Center(child: Text('failed snapshot'),);
                } 
                final countryExperiences = snapshot.data!.docs;
                return SizedBox(
                  height: 312.h,
                  child: ListView.builder(
                      padding: EdgeInsets.only(left: 20.w, right: 10.w),
                      scrollDirection: Axis.horizontal,
                      itemCount: countryExperiences.length,
                      itemBuilder: (context, index) {
                        final exp =
                            countryExperiences[index].data() as Map<String, dynamic>;
                        return Row(
                          children: [
                            Container(
                              width: 287.w,
                              padding: EdgeInsets.symmetric(
                                  vertical: 10.h, horizontal: 10.w),
                              margin: EdgeInsets.symmetric(vertical: 7.h),
                              decoration: BoxDecoration(
                                color: whiteTheme,
                                borderRadius: BorderRadius.circular(14.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: pinkTheme.withOpacity(0.15),
                                    spreadRadius: 2,
                                    blurRadius: 5,
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 90.h,
                                    child: ListView.builder(
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      scrollDirection: Axis.horizontal,
                                      shrinkWrap: true,
                                      itemCount: 5,
                                      itemBuilder: (context, index) {
                                        return Row(
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(7.r),
                                              child: Image.asset(
                                                imgUrl[index],
                                                width: 50.w,
                                                height: 100.h,
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                            SizedBox(
                                              width: 2.w,
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                    height: 15.h,
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 39.w,
                                        height: 39.h,
                                        decoration: BoxDecoration(
                                          color: greenTheme,
                                          borderRadius:
                                              BorderRadius.circular(20.r),
                                        ),
                                        child: Icon(
                                          Icons.person,
                                          size: 22.sp,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 6.w,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                exp['name'],
                                                style:
                                                    TextStyle(fontSize: 9.sp),
                                              ),
                                              Text(
                                              exp['email'],
                                                style: TextStyle(
                                                  fontSize: 9.sp,
                                                  color:
                                                      const Color(0xff6C6C6C),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Container(
                                            width: 17.w,
                                            height: 17.h,
                                            decoration: BoxDecoration(
                                              color: const Color(0xff1BB2F5),
                                              borderRadius:
                                                  BorderRadius.circular(10.r),
                                            ),
                                            child: Icon(
                                              Icons.check,
                                              size: 11.sp,
                                              color: whiteTheme,
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 8.h,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          GestureDetector(
                                            onTap: () {},
                                            child: Container(
                                              margin:
                                                  EdgeInsets.only(left: 2.w),
                                              width: 31.w,
                                              height: 31.h,
                                              decoration: BoxDecoration(
                                                color: whiteTheme,
                                                borderRadius:
                                                    BorderRadius.circular(20.r),
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: Colors.grey
                                                          .withOpacity(0.4),
                                                      spreadRadius: 1,
                                                      blurRadius: 3)
                                                ],
                                              ),
                                              child: Icon(
                                                Icons.phone_outlined,
                                                size: 17.sp,
                                                color: greenTheme,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          GestureDetector(
                                            onTap: () {},
                                            child: Container(
                                              width: 31.w,
                                              height: 31.h,
                                              decoration: BoxDecoration(
                                                color: whiteTheme,
                                                borderRadius:
                                                    BorderRadius.circular(20.r),
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: Colors.grey
                                                          .withOpacity(0.4),
                                                      spreadRadius: 1,
                                                      blurRadius: 3)
                                                ],
                                              ),
                                              child: UnconstrainedBox(
                                                child: Image.asset(
                                                  'assets/images/whatsapp_icon.png',
                                                  width: 17.w,
                                                  height: 17.h,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Container(
                                          width: 52.w,
                                          height: 31.h,
                                          margin: EdgeInsets.only(right: 2.w),
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: whiteTheme,
                                            borderRadius:
                                                BorderRadius.circular(7.r),
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(0.4),
                                                  spreadRadius: 1,
                                                  blurRadius: 3)
                                            ],
                                          ),
                                          child: Text(
                                            'Follow',
                                            style: TextStyle(fontSize: 9.sp),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 7.h,
                                  ),
                                  Text(
                                    maxLines: 4,
                                    overflow: TextOverflow.ellipsis,
                                    exp['storyexperience'],
                                    style: TextStyle(fontSize: 9.sp),
                                  ),
                                  SizedBox(
                                    height: 6.h,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            width: 22.w,
                                            height: 22.h,
                                            margin: EdgeInsets.only(left: 3.w),
                                            decoration: BoxDecoration(
                                              color: whiteTheme,
                                              borderRadius:
                                                  BorderRadius.circular(20.r),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(0.4),
                                                  spreadRadius: 1,
                                                  blurRadius: 3,
                                                )
                                              ],
                                            ),
                                            child: Icon(
                                              Icons.favorite,
                                              size: 15.sp,
                                              color: greenTheme,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          ClipRRect(
                                            borderRadius: BorderRadiusGeometry.circular(25.r),
                                            child: Image.network(
                                             
                                              exp['countryIcon'],
                                              fit: BoxFit.cover,
                                              height: 22.h,
                                               width: 22.w,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 3.w,
                                          ),
                                          Text(
                                            exp['country'],
                                            style: TextStyle(
                                              fontSize: 9.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          Navigator.pushReplacement(context, createRoute(MainScreen(), 666));
                                        },
                                        child: Row(
                                          children: [
                                            Text(
                                              'Read more',
                                              style: TextStyle(
                                                fontSize: 9.sp,
                                              ),
                                            ),
                                            SizedBox(
                                              width: 20.w,
                                            ),
                                            Container(
                                              width: 22.w,
                                              height: 22.h,
                                              margin: EdgeInsets.only(left: 2.w),
                                              decoration: BoxDecoration(
                                                color: greenTheme,
                                                borderRadius:
                                                    BorderRadius.circular(20.r),
                                              ),
                                              child: Icon(
                                                Icons.arrow_forward,
                                                size: 15.sp,
                                                color: whiteTheme,
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                          ],
                        );
                      }),
                );
              }),
          SizedBox(
            height: 10.h,
          ),
          GestureDetector(
            onTap: () {},
            child: Stack(
              children: [
                Container(
                  width: 182.w,
                  height: 33.h,
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.symmetric(horizontal: 22.w),
                  decoration: BoxDecoration(
                    color: whiteTheme,
                    border: Border.all(width: 1, color: pinkTheme),
                    borderRadius: BorderRadius.circular(17.r),
                  ),
                  child: Text(
                    'Go to full Experience',
                    style: TextStyle(fontSize: 9.r),
                  ),
                ),
                Positioned(
                  right: 0,
                  child: Container(
                    width: 33.w,
                    height: 33.h,
                    margin: EdgeInsets.only(left: 2.w),
                    decoration: BoxDecoration(
                      color: pinkTheme,
                      borderRadius: BorderRadius.circular(17.r),
                    ),
                    child: Icon(
                      Icons.arrow_forward,
                      size: 20.sp,
                      color: whiteTheme,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
