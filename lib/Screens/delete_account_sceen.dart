import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/services/auth_layout.dart';
import 'package:pathospy/services/user_service.dart';
import 'package:pathospy/widgets/transiton_route.dart';
import '../services/auth_service.dart';


class DeleteAccountSceen extends StatefulWidget {
  const DeleteAccountSceen({super.key});

  @override
  State<DeleteAccountSceen> createState() => _DeleteAccountSceenState();
}

class _DeleteAccountSceenState extends State<DeleteAccountSceen> {
  TextEditingController emailController = TextEditingController();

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

  void deleteAccount() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showSnackBar('Please fill in all fields', backgroundColor: Colors.black);
      return;
    }
    
    try{

    String uid = authServices.value.currentUser!.uid;
    await userService.value.deleteUserData(uid: uid);

    await authServices.value.deleteAccount(
      email: emailController.text,
      password: passwordController.text,
    );

    _showSnackBar('Account Deleted', backgroundColor: Colors.black);

       Navigator.push(context, createRoute(const AuthLayout(), 600));
    }on FirebaseException catch(e){
      String errorMessage;
       if (e.code == 'user-not-found') {
        errorMessage = "No account found for this email";
      } else if (e.code == 'wrong-password') {
        errorMessage = "Incorrect currentpassword";
      } else if (e.code == 'invalid-email') {
        errorMessage = "Invalid email address";
      } else {
        errorMessage = "Login failed: ${e.message}";
      }
      _showSnackBar(errorMessage, backgroundColor: Colors.black);
    }catch (e){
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
                  'Delete Account',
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
                    deleteAccount();
                 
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
