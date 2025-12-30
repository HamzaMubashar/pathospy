import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/cart_screen.dart';
import 'package:pathospy/Screens/experience_screen.dart';
import 'package:pathospy/Screens/home_screen.dart';
import 'package:pathospy/Screens/profile_screen.dart';
import 'package:pathospy/Screens/saved_screen.dart';
import 'package:pathospy/Screens/virtual_experience_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screen = [
    HomeScreen(),
    const SavedScreen(),
    // const CartScreen(),
    const ExperienceScreen(),
    // const VirtualExperienceScreen(),
    const ProfileScreen(),
  ];
  void onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _builtAnimatedTranstion(int index) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 600),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      child: _screen[_selectedIndex],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: _builtAnimatedTranstion(_selectedIndex),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: whiteTheme,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1), // Shadow color
                spreadRadius: 1, // Spread the shadow
                blurRadius: 10, // Blur effect
                offset:
                    const Offset(0, -5), // Shadow on the upper side (negative y-axis)
              ),
            ],
          ),
          height: 80.h,
          padding: EdgeInsets.only(top: 20.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildNavBarItem('assets/images/home_icon.png', 0),
              SizedBox(width: 20.w),
              buildNavBarItem('assets/images/bookmark_icon.png', 1),
              // SizedBox(width: 20.w),
              // buildNavBarItem('assets/images/cart_icon.png', 2),
              SizedBox(width: 20.w),
              buildNavBarItem('assets/images/edit_icon.png', 2),
              // SizedBox(width: 20.w),
              // buildNavBarItem('assets/images/glasses_icon.png', 4),
              SizedBox(width: 20.w),
              buildNavBarItem('assets/images/profile_icon.png', 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildNavBarItem(String icon, int index) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: SizedBox(
        width: 30.w,
        height: 30.h,
        child: UnconstrainedBox(
          child: Image.asset(
            icon,
            width: 16.w,
            height: 16.h,
            color:
                _selectedIndex == index ? pinkTheme : const Color(0xff7E7A7A),
      ),
          ),
        ),
    );
  }
}
