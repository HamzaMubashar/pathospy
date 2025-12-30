import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import '../services/auth_service.dart';

class UpdatePasswordScreen extends StatefulWidget {
  const UpdatePasswordScreen({super.key});

  @override
  State<UpdatePasswordScreen> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordScreen> {
  TextEditingController emailController = TextEditingController();

  TextEditingController currentPasswordController = TextEditingController();

  TextEditingController newpasswordController = TextEditingController();

  String errorMessage = '';

  void changePassword() async {
    String email = emailController.text.trim();
    String currentPassword = currentPasswordController.text.trim();
    String newpassword = newpasswordController.text.trim();

    if (email.isEmpty || currentPassword.isEmpty || newpassword.isEmpty) {
      errorMessage = "Please fill in all fields";
      return;
    }
    try {
      await authServices.value.changePassword(
        email: emailController.text.trim(),
        currentPassword: currentPasswordController.text.trim(),
        newPassword: newpasswordController.text.trim(),
      );

     ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'Password Changed successfully',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black,
        behavior: SnackBarBehavior.floating,
        padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
      ),
    );
    } on FirebaseException catch (e) {
      if (e.code == 'user-not-found') {
        errorMessage = "No account found for this email";
      } else if (e.code == 'wrong-password') {
        errorMessage = "Incorrect currentpassword";
      } else if (e.code == 'invalid-email') {
        errorMessage = "Invalid email address";
      } else {
        errorMessage = "Login failed: ${e.message}";
      }
      return;
    } catch (e) {
      errorMessage = 'Something went wrong';
    }
  }

  @override
  Widget build(BuildContext context) {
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
                  'Change Password',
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
                SizedBox(
                  width: 390.w,
                  height: 47.h,
                  child: TextFormField(
                    controller: currentPasswordController,
                    style: TextStyle(fontSize: 11.sp),
                    decoration: InputDecoration(
                      hintText: 'Current password',
                      hintStyle: TextStyle(
                          fontSize: 11.sp, color: Colors.black, height: 1.5.h),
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
                  height: 10.h,
                ),
                SizedBox(
                  width: 390.w,
                  height: 47.h,
                  child: TextFormField(
                    obscureText: true,
                    controller: newpasswordController,
                    style: TextStyle(fontSize: 11.sp),
                    decoration: InputDecoration(
                      hintText: 'New password',
                      hintStyle: TextStyle(
                          fontSize: 11.sp, color: Colors.black, height: 1.5.h),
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
                  height: 10.h,
                ),
                Text(
                  errorMessage,
                  style: TextStyle(fontSize: 10.sp, color: Colors.red),
                ),
                SizedBox(
                  height: 400.h,
                ),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    changePassword();
                    setState(() {});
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
                      'CHANGE PASSWORD',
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
