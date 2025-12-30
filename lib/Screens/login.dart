import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/forgot_password_screen.dart';
import 'package:pathospy/Screens/signup_screen.dart';
import 'package:pathospy/services/auth_service.dart';
import '../widgets/transiton_route.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
 
 
  
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void _showSnackBar(String message, {required Color backgroundColor}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(color: Colors.black),
        ),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
      ),
    );
  }

  void login(BuildContext context) async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showSnackBar("Please fill in all fields",
          backgroundColor: lightGreenThem);
      return;
    }
    try {
      await authServices.value.signIn(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      _showSnackBar("Login Successful!", backgroundColor: lightGreenThem);
    } on FirebaseException catch (e) {
      String errorMessage;
      if (e.code == 'user-not-found') {
        errorMessage = "No account found for this email";
      } else if (e.code == 'wrong-password') {
        errorMessage = "Incorrect password";
      } else if (e.code == 'invalid-email') {
        errorMessage = "Invalid email address";
      } else {
        errorMessage = "Login failed: ${e.message}";
      }

      _showSnackBar(errorMessage, backgroundColor: lightGreenThem);
    } catch (e) {
      _showSnackBar('Something went wrong.please try again.',
          backgroundColor: lightGreenThem);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              // padding: EdgeInsets.zero,
              margin: EdgeInsets.zero,
              alignment: Alignment.bottomCenter,
              width: 430.w,
              height: 935.h,
              color: greenTheme,
              child: Image.asset(
                'assets/images/decorative.png',
                width: 450.w,
                height: 230.h,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: 210.h,
                    ),
                    Image.asset(
                      'assets/images/p_icon.png',
                      width: 82.w,
                      height: 95.h,
                    ),
                    SizedBox(
                      height: 210.h,
                    ),
                    SizedBox(
                      width: 277.w,
                      height: 47.h,
                      child: TextFormField(
                        keyboardType: TextInputType.emailAddress,
            
                        controller: emailController,
                        style: TextStyle(fontSize: 11.sp),
                        decoration: InputDecoration(
                          hintText: 'Email',
                          hintStyle: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.black,
                              height: 1.5.h),
                          fillColor: Colors.white,
                          filled: true,
                          prefixIcon: UnconstrainedBox(
                            child: Image.asset(
                              'assets/images/email_icon.png',
                              width: 12.w,
                              height: 12.h,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    SizedBox(
                      width: 277.w,
                      height: 47.h,
                      child: TextFormField(
                        controller: passwordController,
                        obscureText: true,
                        style: TextStyle(fontSize: 11.sp),
                        decoration: InputDecoration(
                          hintText: 'Password',
                          hintStyle: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.black,
                              height: 1.5.h),
                          fillColor: Colors.white,
                          filled: true,
                          prefixIcon: UnconstrainedBox(
                            child: Image.asset(
                              'assets/images/password_icon.png',
                              width: 12.w,
                              height: 12.h,
                            ),
                          ),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide.none),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    Align(
                      alignment: const Alignment(0.5, 1),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(context,
                              createRoute(const ForgotPasswordScreen(), 600));
                        },
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(fontSize: 11.sp, color: whiteTheme),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    GestureDetector(
                      onTap: () {
                        login(context);
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: 277.w,
                        height: 47.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          color: pinkTheme,
                        ),
                        child: Text(
                          'LOGIN',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Text(
                      'Or continue with',
                      style: TextStyle(fontSize: 11.sp, color: whiteTheme),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: Image.asset(
                            'assets/images/meta.png',
                            width: 40.w,
                            height: 40.h,
                          ),
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Image.asset(
                            'assets/images/google.png',
                            width: 40.w,
                            height: 40.h,
                          ),
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Image.asset(
                            'assets/images/apple.png',
                            width: 40.w,
                            height: 40.h,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 70.h,
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Navigator.pushReplacement(
                            context, createRoute(SignupScreen(), 800));
                      },
                      child: Text(
                        'CREATE ACCOUNT',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
