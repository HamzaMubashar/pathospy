import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/login.dart';
import 'package:pathospy/services/auth_layout.dart';
import '../services/user_service.dart';
import '../services/auth_service.dart';
import 'package:pathospy/widgets/transiton_route.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  File? profileImage;
  bool isloading = false;
  final ImagePicker picker = ImagePicker();

  Future<void> imagePicked() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        profileImage = File(pickedFile.path);
      });
    }
  }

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

  void createAccount(BuildContext context) async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String username = usernameController.text.trim();

    if (email.isEmpty || password.isEmpty || username.isEmpty) {
      _showSnackBar("Please fill in all fields",
          backgroundColor: lightGreenThem);
      return;
    }
    try {
      setState(() {
        isloading = true;
      });

       final usernameQuery = await FirebaseFirestore.instance
          .collection('users')
          .where('username', isEqualTo: username)
          .get();

      if (usernameQuery.docs.isNotEmpty) {
        throw Exception('Username already taken');
      }
      await authServices.value.createAccount(
        email: emailController.text,
        password: passwordController.text,
      );

      String uid = authServices.value.currentUser!.uid;
      // String downloadImgUrl =
      //     await userService.value.uploadProfileImage(profileImage!, uid);

      await userService.value.setUserData(
        uid: uid,
        email: email,
        username: username,
        // image: downloadImgUrl,
      );

      _showSnackBar("Account created Successful!",
          backgroundColor: lightGreenThem);

      Navigator.push(context, createRoute(const AuthLayout(), 600));
    } on FirebaseException catch (e) {
      String errorMessage;
      if (e.code == 'wrong-password') {
        errorMessage = "Incorrect password";
      } else if (e.code == 'invalid-email') {
        errorMessage = "Invalid email address";
      } else if (e.code == 'email-already-in-use') {
        errorMessage = 'This email is already registered';
      } else if (e.code == 'weak-password') {
        errorMessage = 'Password too weak';
      } else {
        errorMessage = "Login failed: ${e.message}";
      }

      _showSnackBar(errorMessage, backgroundColor: lightGreenThem);
    } catch (e) {
      _showSnackBar('$e', backgroundColor: lightGreenThem);
    } finally {
      setState(() {
        isloading = false;
      });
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

              width: 430.w,
              height: 935.h,
              color: greenTheme,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context, createRoute(const LoginScreen(), 800));
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(
                            vertical: 20.h, horizontal: 20.w),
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
                  Image.asset(
                    'assets/images/decorative.png',
                    width: 450.w,
                    height: 230.h,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/p_icon.png',
                      width: 82.w,
                      height: 95.h,
                    ),
                    SizedBox(
                      height: 100.h,
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: imagePicked,
                      child: CircleAvatar(
                        radius: 40.r,
                        backgroundColor: whiteTheme,
                        backgroundImage: profileImage != null
                            ? FileImage(profileImage!)
                            : null,
                        child: profileImage == null
                            ? Icon(
                                Icons.person,
                                color: greenTheme,
                                size: 60.sp,
                              )
                            : null,
                      ),
                    ),
                    //  GestureDetector(
                    //       onTap: (){},
                    //       child: Container(
                    //         width: 66.w,
                    //         height: 66.h,
                    //         decoration: BoxDecoration(
                    //           color: whiteTheme,
                    //           borderRadius: BorderRadius.circular(30.r),
                    //         ),
                    //         child: Icon(
                    //           Icons.person,
                    //           size: 55.sp,
                    //           color: Colors.grey[400],
                    //         ),
                    //       ),
                    //     ),
                    SizedBox(
                      height: 20.h,
                    ),
                    SizedBox(
                      width: 277.w,
                      height: 47.h,
                      child: TextFormField(
                        controller: usernameController,
                        style: TextStyle(fontSize: 11.sp),
                        decoration: InputDecoration(
                          hintText: 'Username',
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
                              borderSide: BorderSide.none),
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
                              borderSide: BorderSide.none),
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
                        obscureText: true,
                        controller: passwordController,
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
                      height: 30.h,
                    ),
                    GestureDetector(
                      onTap: () {
                        createAccount(context);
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
                          'CREATE',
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
