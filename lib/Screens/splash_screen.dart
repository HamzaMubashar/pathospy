import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/services/auth_layout.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => const AuthLayout()));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Container(
            color: greenTheme,
            width: 430.w,
            height: 935.h,
            child: UnconstrainedBox(
              child: Image.asset(
                'assets/images/p_icon.png',
                width: 151.w,
                height: 175.h,
              ),
            ),
          ),
          Positioned(
            bottom: 0.h,
            child: Image.asset(
              'assets/images/decorative.png',
              width: 450.w,
              height: 242.h,
            ),
          ),
        ],
      ),
    );
  }
}
