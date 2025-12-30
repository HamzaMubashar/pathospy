import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/chatting_screen.dart';
import 'package:pathospy/Screens/experience_detail_screen.dart';
import 'package:pathospy/Screens/share_experience_screen.dart';
import 'package:pathospy/services/auth_service.dart';
import 'package:pathospy/services/experience_service.dart';
import 'package:pathospy/services/user_service.dart';
import 'package:pathospy/widgets/transiton_route.dart';

class AllExp extends StatefulWidget {
  const AllExp({super.key});

  @override
  State<AllExp> createState() => _AllExpState();
}

class _AllExpState extends State<AllExp> {
  String currentuserName = '';

  final List<String> imgUrl = [
    'assets/images/switzerland_6.png',
    'assets/images/switzerland_7.png',
    'assets/images/switzerland_6.png',
    'assets/images/switzerland_7.png',
    'assets/images/switzerland_6.png',
  ];
  
  Future<void> getCurrentUserName() async {
    String uid = authServices.value.currentUser!.uid;
    var data = await userService.value.getUserData(uid: uid);

    if (data != null) {
      currentuserName = data['username'] ?? '';

      setState(() {});
    } else {
      currentuserName = 'Unknow';
      setState(() {});
    }
  }

    @override
  void initState() {
    // TODO: implement initState
    getCurrentUserName();
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              children: [
                Container(
                  width: 42.w,
                  height: 42.h,
                  decoration: BoxDecoration(
                    color: whiteTheme,
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: Icon(
                    Icons.person,
                    size: 40.sp,
                  ),
                ),
                SizedBox(
                  width: 2.w,
                ),
                Stack(
                  children: [
                    SizedBox(
                      width: 345.w,
                      height: 48.h,
                      // color: Colors.amber,
                    ),
                    Positioned(
                      right: 2.w,
                      top: 4.h,
                      child: Container(
                        width: 325.w,
                        height: 42.h,
                        decoration: BoxDecoration(
                          color: whiteTheme,
                          borderRadius: BorderRadius.circular(9.r),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.grey.withOpacity(0.4),
                                spreadRadius: 1,
                                blurRadius: 3)
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0.w,
                      top: 11.h,
                      child: Image.asset(
                        'assets/images/polygon.png',
                        width: 40.w,
                        height: 30.h,
                      ),
                    ),
                    Positioned(
                      right: 2.w,
                      top: 4.h,
                      child: Container(
                        width: 325.w,
                        height: 42.h,
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        decoration: BoxDecoration(
                          color: whiteTheme,
                          borderRadius: BorderRadius.circular(9.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Share your exerience',
                              style: TextStyle(fontSize: 9.sp),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  createRoute(ShareExperienceScreen(), 600),
                                );
                              },
                              child: Container(
                                width: 114.w,
                                height: 29.h,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: whiteTheme,
                                  borderRadius: BorderRadius.circular(15.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: greenTheme.withOpacity(0.6),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                    )
                                  ],
                                ),
                                child: Text(
                                  'Create Post',
                                  style: TextStyle(fontSize: 9.sp),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          //-----------------unFollowing Card---------------------------
          StreamBuilder<QuerySnapshot>(
              stream: experienceService.value.getAllExperiences(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return Center(
                      child: Text(
                    "No experiences yet.",
                    style: TextStyle(fontSize: 11.sp),
                  ));
                }

                final experience = snapshot.data!.docs;
                return SizedBox(
                  height: 578.h,
                  child: ListView.builder(
                      itemCount: experience.length,
                      itemBuilder: (context, index) {
                        final exp =
                            experience[index].data() as Map<String, dynamic>;
                        bool isAnonymous = exp['anonymous'] ?? false;
                        String uid = authServices.value.currentUser!.uid;
                        var data = userService.value.getUserData(uid: uid);

                        return Column(
                          children: [
                            if (!isAnonymous)
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    createRoute(
                                        ExperienceDetailScreen(
                                          imagesUrl: imgUrl,
                                          experience: exp,
                                        ),
                                        600),
                                  );
                                },
                                child: UnconstrainedBox(
                                  child: Container(
                                    width: 390.w,
                                    // height: 340.h,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10.w, vertical: 10.h),
                                    margin: EdgeInsets.only(
                                        left: 6.w,
                                        right: 6.w,
                                        top: 8.h,
                                        bottom: 8.h),
                                    decoration: BoxDecoration(
                                      color: whiteTheme,
                                      borderRadius: BorderRadius.circular(20.r),
                                      boxShadow: [
                                        BoxShadow(
                                          color: pinkTheme.withOpacity(0.2),
                                          spreadRadius: 2,
                                          blurRadius: 5,
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: 153.h,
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
                                                        BorderRadius.circular(
                                                            7.r),
                                                    child: Image.asset(
                                                      imgUrl[index],
                                                      width: 70.w,
                                                      height: 152.h,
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  width: 39.w,
                                                  height: 39.h,
                                                  decoration: BoxDecoration(
                                                    color: greenTheme,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20.r),
                                                  ),
                                                  child: Icon(
                                                    Icons.person,
                                                    size: 22.sp,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 6.w,
                                                ),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Text(
                                                          exp['name'],
                                                          style: TextStyle(
                                                              fontSize: 11.sp),
                                                        ),
                                                        SizedBox(
                                                          width: 20.w,
                                                        ),
                                                        Container(
                                                          width: 17.w,
                                                          height: 17.h,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: const Color(
                                                                0xff1BB2F5),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10.r),
                                                          ),
                                                          child: Icon(
                                                            Icons.check,
                                                            size: 11.sp,
                                                            color: whiteTheme,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Text(
                                                      exp['email'],
                                                      style: TextStyle(
                                                        fontSize: 9.sp,
                                                        color: const Color(
                                                            0xff6C6C6C),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Row(
                                                  children: [
                                                    GestureDetector(
                                                      onTap: () {},
                                                      child: Container(
                                                        margin: EdgeInsets.only(
                                                            left: 2.w),
                                                        width: 31.w,
                                                        height: 31.h,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: whiteTheme,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20.r),
                                                          boxShadow: [
                                                            BoxShadow(
                                                                color: Colors
                                                                    .grey
                                                                    .withOpacity(
                                                                        0.4),
                                                                spreadRadius: 1,
                                                                blurRadius: 3)
                                                          ],
                                                        ),
                                                        child: Icon(
                                                          Icons.phone_outlined,
                                                          size: 17.sp,
                                                          color: pinkTheme,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 5.w,
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        Navigator.push(
                                                            context,
                                                            createRoute(
                                                                ChatScreen(
                                                                  username: exp[
                                                                      'name'],
                                                                  currentUserName:
                                                                      currentuserName,
                                                                  receiverId:
                                                                      exp['name'],
                                                                ),
                                                                666));
                                                      },
                                                      child: Container(
                                                        width: 31.w,
                                                        height: 31.h,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: whiteTheme,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20.r),
                                                          boxShadow: [
                                                            BoxShadow(
                                                                color: Colors
                                                                    .grey
                                                                    .withOpacity(
                                                                        0.4),
                                                                spreadRadius: 1,
                                                                blurRadius: 3)
                                                          ],
                                                        ),
                                                        child: UnconstrainedBox(
                                                          child: Image.asset(
                                                            'assets/images/whatsapp_icon.png',
                                                            width: 17.w,
                                                            height: 17.h,
                                                            color: pinkTheme,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 5.w,
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {},
                                                      child: Container(
                                                        width: 67.w,
                                                        height: 31.h,
                                                        margin: EdgeInsets.only(
                                                            right: 2.w),
                                                        alignment:
                                                            Alignment.center,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: whiteTheme,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      7.r),
                                                          boxShadow: [
                                                            BoxShadow(
                                                                color: Colors
                                                                    .grey
                                                                    .withOpacity(
                                                                        0.4),
                                                                spreadRadius: 1,
                                                                blurRadius: 3)
                                                          ],
                                                        ),
                                                        child: Text(
                                                          'Follow',
                                                          style: TextStyle(
                                                              fontSize: 9.sp),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 10.h,
                                        ),
                                        SizedBox(
                                          width: 371.w,
                                          child: Text(
                                            maxLines: 4,
                                            overflow: TextOverflow.ellipsis,
                                            exp['storyexperience'],
                                            style: TextStyle(fontSize: 9.sp),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10.h,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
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
                                                  margin: EdgeInsets.only(
                                                      left: 2.w),
                                                  decoration: BoxDecoration(
                                                    color: greenTheme,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20.r),
                                                  ),
                                                  child: Icon(
                                                    Icons.arrow_forward,
                                                    size: 15.sp,
                                                    color: whiteTheme,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 7.w,
                                                ),
                                                ClipRRect(
                                                  borderRadius:
                                                      BorderRadiusGeometry
                                                          .circular(25.r),
                                                  child: Image.network(
                                                    exp['countryIcon'],
                                                    width: 22.w,
                                                    height: 22.h,
                                                    fit: BoxFit.cover,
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
                                            Row(
                                              children: [
                                                GestureDetector(
                                                  onTap: () {},
                                                  child: Container(
                                                    width: 31.w,
                                                    height: 31.h,
                                                    decoration: BoxDecoration(
                                                      color: whiteTheme,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20.r),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: pinkTheme
                                                              .withOpacity(
                                                                  0.15),
                                                          spreadRadius: 2,
                                                          blurRadius: 2,
                                                        ),
                                                      ],
                                                    ),
                                                    child: UnconstrainedBox(
                                                      child: Image.asset(
                                                        'assets/images/like_icon.png',
                                                        width: 17.w,
                                                        height: 17.h,
                                                        color: pinkTheme,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 5.w,
                                                ),
                                                GestureDetector(
                                                  onTap: () {},
                                                  child: Container(
                                                    margin: EdgeInsets.only(
                                                        left: 2.w),
                                                    width: 32.w,
                                                    height: 32.h,
                                                    decoration: BoxDecoration(
                                                      color: whiteTheme,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20.r),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: greenTheme
                                                              .withOpacity(0.6),
                                                          spreadRadius: 1,
                                                          blurRadius: 2,
                                                        )
                                                      ],
                                                    ),
                                                    child: Icon(
                                                      Icons.favorite_outline,
                                                      size: 19.sp,
                                                      color: greenTheme,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            // ---------------Anonymous Post-------------------
                            if (isAnonymous)
                              Container(
                                width: 390.w,
                                // height: 320.h,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10.w, vertical: 10.h),
                                margin: EdgeInsets.only(
                                  left: 5.w,
                                  right: 5.w,
                                  top: 8.h,
                                ),
                                decoration: BoxDecoration(
                                  color: whiteTheme,
                                  borderRadius: BorderRadius.circular(20.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: pinkTheme.withOpacity(0.2),
                                      spreadRadius: 2,
                                      blurRadius: 5,
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 153.h,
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
                                                  width: 70.w,
                                                  imgUrl[index],
                                                  height: 152.h,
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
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
                                            Text(
                                              exp['name'],
                                              style: TextStyle(
                                                fontSize: 11.sp,
                                              ),
                                            ),
                                          ],
                                        ),
                                        GestureDetector(
                                          onTap: () {},
                                          child: Container(
                                            width: 67.w,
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
                                              'follow',
                                              style: TextStyle(fontSize: 9.sp),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    SizedBox(
                                      width: 371.w,
                                      child: Text(
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        exp['storyexperience'],
                                        style: TextStyle(
                                          fontSize: 9.sp,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {},
                                          child: Container(
                                            margin: EdgeInsets.only(left: 2.w),
                                            width: 28.w,
                                            height: 28.h,
                                            decoration: BoxDecoration(
                                              color: whiteTheme,
                                              borderRadius:
                                                  BorderRadius.circular(20.r),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: greenTheme
                                                      .withOpacity(0.6),
                                                  spreadRadius: 1,
                                                  blurRadius: 2,
                                                )
                                              ],
                                            ),
                                            child: Icon(
                                              Icons.favorite_outline,
                                              size: 19.sp,
                                              color: greenTheme,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 5.w,
                                        ),
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadiusGeometry.circular(
                                                  25.r),
                                          child: Image.network(
                                            exp['countryIcon'],
                                            width: 22.w,
                                            fit: BoxFit.cover,
                                            height: 22.h,
                                          ),
                                        ),
                                        SizedBox(
                                          width: 5.w,
                                        ),
                                        Text(
                                          exp['country'],
                                          style: TextStyle(
                                            fontSize: 9.sp,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                          ],
                        );
                      }),
                );
              }),
        ],
      ),
    );
  }
}
