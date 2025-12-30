import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/services/auth_service.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    String errorMessage = '';

    void resetPassword() async {
      String email = emailController.text.trim();
          if (email.isEmpty) {

        errorMessage = "Please fill in all fields";
        return;
      }
    
    
      try {
        await authServices.value.resetPassword(
          email: emailController.text.trim(),
        );
         SnackBar(
        content: const Text(
          'Please check your email',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: greenTheme,
        behavior: SnackBarBehavior.floating,
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
      );
      } on FirebaseException catch (e) {
        
        if (e.code == 'user-not-found') {
          errorMessage = "No account found for this email";
        } else if (e.code == 'invalid-email') {
          errorMessage = "Invalid email address";
        } else {
          errorMessage = "Login failed: ${e.message}";
        }
      
        errorMessage;
      } catch (e) {
        errorMessage = 'Something went wrong.';
      }
    }

    return SafeArea(
      child: Scaffold(
        backgroundColor: lightGreenThem,
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(
                          vertical: 20.h, horizontal: 10.w),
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
                SizedBox(
                  height: 60.h,
                ),
                Text(
                  'Reset Password',
                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: 70.h,
                ),
                SizedBox(
                  width: 390.w,
                  height: 47.h,
                  child: TextFormField(
                    controller: emailController,
                    style: TextStyle(fontSize: 11.sp),
                    decoration: InputDecoration(
                      hintText: 'Email',
                      hintStyle: TextStyle(
                          fontSize: 11.sp, color: Colors.black, height: 1.5.h),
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
                          borderSide: BorderSide.none),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),
                Text(
                  errorMessage,
                  style: TextStyle(fontSize: 10.sp, color: Colors.red),
                ),
                SizedBox(
                  height: 500.h,
                ),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    resetPassword();
                  setState(() {
                    
                  });
                  },
                  child: Container(
                    alignment: Alignment.center,
                    width: 390.w,
                    height: 47.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: pinkTheme,
                    ),
                    child: Text(
                      'Delete',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
