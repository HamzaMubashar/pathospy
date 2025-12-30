import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/services/auth_service.dart';
import 'package:pathospy/services/user_service.dart';

class ChangeEmailScreen extends StatefulWidget {
  const ChangeEmailScreen({super.key});

  @override
  State<ChangeEmailScreen> createState() => _ChangeEmailScreenState();
}

class _ChangeEmailScreenState extends State<ChangeEmailScreen> {
  TextEditingController newEmailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String errorMessage = '';

  void _showSnackBar(String message, {required Color backgroundColor}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
      ),
    );
  }

  void changeEmail() async {
    String newEmail = newEmailController.text.trim();
    String password = passwordController.text.trim();

    if (newEmail.isEmpty || password.isEmpty) {
      _showSnackBar('Please fill in all fields', backgroundColor: Colors.black);
      return;
    }

    try {
      await authServices.value.changeEmail(
        newEmail: newEmail,
        password: password,
      );
 
    String uid = authServices.value.currentUser!.uid;
    await userService.value.updateEmail(uid:uid,newEmail: newEmail);

    _showSnackBar('Email Changed Successfully', backgroundColor: Colors.black);
    
    } on FirebaseException catch (e) {
       String errorMessage;
      if (e.code == 'wrong-password') {
        errorMessage = "Incorrect currentpassword";
      }  else {
        errorMessage = "Login failed: ${e.message}";
      }
      _showSnackBar(errorMessage, backgroundColor: Colors.black);
    } catch (e){
       _showSnackBar('Something Went Wrong', backgroundColor: Colors.black);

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
                  'Change email',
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
                    controller: newEmailController,
                    style: TextStyle(fontSize: 11.sp),
                    decoration: InputDecoration(
                      hintText: 'New email',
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
                    obscureText: true,
                    controller: passwordController,
                    style: TextStyle(fontSize: 11.sp),
                    decoration: InputDecoration(
                      hintText: 'Password',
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
                  height: 480.h,
                ),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    changeEmail();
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
                      'CHANGE',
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
