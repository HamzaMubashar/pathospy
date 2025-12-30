import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:pathospy/Screens/pathospy_screen.dart';
import 'package:pathospy/widgets/button_tabbars2/all_exp.dart';
import 'package:pathospy/widgets/button_tabbars2/following_exp.dart';
import 'package:pathospy/widgets/button_tabbars2/most_helpful_exp.dart';
import 'package:pathospy/widgets/button_tabbars2/recent_exp.dart';
import 'package:pathospy/widgets/transiton_route.dart';

class ExperienceScreen extends StatefulWidget {
  const ExperienceScreen({super.key});

  @override
  State<ExperienceScreen> createState() => _ExperienceScreenState();
}

class _ExperienceScreenState extends State<ExperienceScreen>
    with TickerProviderStateMixin {
  TabController? _controller;
  int selectedIndex = 0;

  

  @override
  void initState() {
    super.initState();
    _controller = TabController(vsync: this, length: 4);
    setState(() {
      selectedIndex = _controller!.index;
    });
  }

  @override
  void dispose() {
    _controller!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGreenThem,
      appBar: AppBar(
        backgroundColor: whiteTheme,
        elevation: 4,
        shadowColor: Colors.grey.withOpacity(0.5),
        title: Text(
          'Experience',
          style: TextStyle(
            fontSize: 12.sp,
            color: greenTheme,
          ),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  createRoute(const PathospyScreen(), 600),
                );
              },
              child: Image.asset(
                'assets/images/p_icon.png',
                width: 18.w,
                height: 20.h,
              ),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 20.h, right: 20.w, left: 20.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  width: 290.w,
                  height: 45.h,
                  padding: EdgeInsets.only(left: 15.w, right: 5.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.r),
                    boxShadow: [
                      BoxShadow(
                        color: pinkTheme.withOpacity(0.15),
                        spreadRadius: 2,
                        blurRadius: 5,
                      )
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'All Countries',
                        style: TextStyle(fontSize: 14.sp, color: pinkTheme),
                      ),
                      Container(
                        width: 35.w,
                        height: 35.h,
                        decoration: BoxDecoration(
                          color: const Color(0xffFFF3FD),
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: UnconstrainedBox(
                          child: Image.asset(
                            'assets/images/arrow_down_icon.png',
                            width: 15.w,
                            height: 15.h,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 5.w,
                ),
                Container(
                  width: 45.w,
                  height: 45.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.r),
                    boxShadow: [
                      BoxShadow(
                        color: pinkTheme.withOpacity(0.15),
                        spreadRadius: 2,
                        blurRadius: 5,
                      )
                    ],
                  ),
                  child: UnconstrainedBox(
                    child: Image.asset(
                      'assets/images/search_icon.png',
                      width: 15.w,
                      height: 15.h,
                    ),
                  ),
                ),
                SizedBox(
                  width: 5.w,
                ),
                Container(
                  width: 45.w,
                  height: 45.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.r),
                    boxShadow: [
                      BoxShadow(
                        color: greenTheme.withOpacity(0.5),
                        spreadRadius: 1,
                        blurRadius: 5,
                      )
                    ],
                  ),
                  child: Icon(
                    Icons.favorite_outline,
                    color: greenTheme,
                    size: 20.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Container(
            width: 390.w,
            height: 36.h,
            decoration: BoxDecoration(
              color: const Color(0xffC6E2AA),
              borderRadius: BorderRadius.circular(7.r),
            ),
            child: ButtonsTabBar(
              controller: _controller,
              width: 97.w,
              height: 28.h,
              contentCenter: true,
              labelStyle: TextStyle(color: whiteTheme, fontSize: 9.sp),
              unselectedLabelStyle:
                  TextStyle(color: Colors.black, fontSize: 9.sp),
              backgroundColor: pinkTheme,
              unselectedBackgroundColor: whiteTheme,
              tabs: const [
                Tab(
                  // icon: Image.asset(
                  //   'assets/images/person_icon.png',
                  //   width: 10.w,
                  //   height: 10.h,
                  //   color: selectedIndex == 0 ? whiteTheme : Colors.black,
                  // ),
                  text: 'All',
                ),
                Tab(
                  // icon: Image.asset(
                  //   'assets/images/person_icon.png',
                  //   width: 10.w,
                  //   height: 10.h,
                  // ),
                  text: 'Following',
                ),
                Tab(
                  text: 'Recent',
                ),
                Tab(
                  text: 'Most Helpful',
                ),
              ],
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          Expanded(
            child: TabBarView(
              controller: _controller,
              children: [
                AllExp(),
                FollowingExp(),
                const RecentExp(),
                const MostHelpfulExp(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
