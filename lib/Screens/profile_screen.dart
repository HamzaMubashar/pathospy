import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/change_email_screen.dart';
import 'package:pathospy/Screens/delete_account_sceen.dart';
import 'package:pathospy/Screens/update_password_screen.dart';
// import 'package:pathospy/Screens/login.dart';
// import 'package:pathospy/models/auth_service.dart';
import '../services/auth_service.dart';
import 'package:pathospy/widgets/toggle_tab.dart';
import 'package:pathospy/widgets/transiton_route.dart';
// import 'package:pathospy/widgets/transiton_route.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void logout()async{
    try{
  await authServices.value.logout();
    }on FirebaseException catch (e){
      print(e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteTheme,
        elevation: 4,
        shadowColor: Colors.grey.withOpacity(0.5),
        title: Text(
          'Settings',
          style: TextStyle(
            fontSize: 12.sp,
            color: greenTheme,
          ),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: GestureDetector(
              onTap: () {
                logout();
                
              },
              child: Text(
                'Logout',
                style: TextStyle(
                  fontSize: 11.sp,
                ),
              ),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'General',
                style: TextStyle(
                  fontSize: 15.sp,
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
              //------------APPEARENCE---------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/appearence_icon.png',
                        width: 15.w,
                        height: 15.h,
                      ),
                      SizedBox(
                        width: 15.w,
                      ),
                      Text(
                        'Appearance',
                        style: TextStyle(
                          fontSize: 11.sp,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'System Default',
                        style: TextStyle(
                          fontSize: 11.sp,
                        ),
                      ),
                      SizedBox(
                        width: 30.w,
                      ),
                      Image.asset(
                        'assets/images/drop_down_icon.png',
                        width: 13.w,
                        height: 10.h,
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(),
              //------------App Langauge------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/language2_icon.png',
                        width: 19.w,
                        height: 19.h,
                      ),
                      SizedBox(
                        width: 11.w,
                      ),
                      Text(
                        'App language',
                        style: TextStyle(
                          fontSize: 11.sp,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'Eng',
                        style: TextStyle(
                          fontSize: 11.sp,
                        ),
                      ),
                      SizedBox(
                        width: 15.w,
                      ),
                      Image.asset(
                        'assets/images/drop_down_icon.png',
                        width: 13.w,
                        height: 10.h,
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/thermostate_icon.png',
                        width: 15.w,
                        height: 15.h,
                      ),
                      SizedBox(
                        width: 15.w,
                      ),
                      Text(
                        'Temperate',
                        style: TextStyle(
                          fontSize: 11.sp,
                        ),
                      ),
                    ],
                  ),
                  ToggleTab('\u00B0C', 'F\u00B0'),
                ],
              ),
              const Divider(),
              //-----------------Push Notifications------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/notify2_icon.png',
                        width: 15.w,
                        height: 17.h,
                      ),
                      SizedBox(
                        width: 15.w,
                      ),
                      Text(
                        'Push Notifications',
                        style: TextStyle(
                          fontSize: 11.sp,
                        ),
                      ),
                    ],
                  ),
                  ToggleTab('On', 'Off'),
                ],
              ),
              const Divider(),
              //--------------Email Notification----------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/email2_icon.png',
                        width: 15.w,
                        height: 15.h,
                      ),
                      SizedBox(
                        width: 15.w,
                      ),
                      Text(
                        'Email Notifications',
                        style: TextStyle(
                          fontSize: 11.sp,
                        ),
                      ),
                    ],
                  ),
                  ToggleTab('On', 'Off'),
                ],
              ),
              const Divider(),
              SizedBox(
                height: 20.h,
              ),
              Text(
                'Profile',
                style: TextStyle(
                  fontSize: 15.sp,
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
              //----------Profile Image------------
              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 19.w,
                          height: 19.h,
                          decoration: BoxDecoration(
                            color: greenTheme,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Icon(
                            Icons.person,
                            size: 12.sp,
                          ),
                        ),
                        SizedBox(
                          width: 11.w,
                        ),
                        Text(
                          'Profile Image ',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'Edit',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 15.sp,
                          color: pinkTheme,
                        )
                      ],
                    ),
                  ],
                ),
              ),
              const Divider(),
              //---------Email-----------
              GestureDetector(
                onTap: () {
                  Navigator.push(context, createRoute(ChangeEmailScreen(), 600));
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/images/email_icon.png',
                          width: 15.w,
                          height: 15.h,
                          color: const Color(0xff707070),
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Text(
                          'Email',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'Change',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 15.sp,
                          color: pinkTheme,
                        )
                      ],
                    ),
                  ],
                ),
              ),
              const Divider(),
              //---------Password---------
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  Navigator.push(context, createRoute(UpdatePasswordScreen(), 600),);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/images/password_icon.png',
                          width: 15.w,
                          height: 15.h,
                          color: const Color(0xff707070),
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Text(
                          'Password',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'Change',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 15.sp,
                          color: pinkTheme,
                        )
                      ],
                    ),
                  ],
                ),
              ),
              const Divider(),
              //-------------Delete Account----------
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  Navigator.push(context, createRoute(DeleteAccountSceen(), 600));
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.delete_outline,
                          size: 20.sp,
                          color: const Color(0xff707070),
                        ),
                        SizedBox(
                          width: 11.w,
                        ),
                        Text(
                          'Delete Account',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 15.sp,
                      color: pinkTheme,
                    )
                  ],
                ),
              ),
              const Divider(),
              //------------Get Verified-------
              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 17.w,
                          height: 17.h,
                          decoration: BoxDecoration(
                            color: const Color(0xff1BB2F5),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Icon(
                            Icons.check,
                            size: 11.sp,
                            color: whiteTheme,
                          ),
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Text(
                          'Get verified (Professional account)',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 15.sp,
                      color: pinkTheme,
                    )
                  ],
                ),
              ),
              const Divider(),
              //--------------My Contributions-----
              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/images/notes_icon.png',
                          width: 16.w,
                          height: 16.h,
                        ),
                        SizedBox(
                          width: 17.w,
                        ),
                        Text(
                          'My contributions',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 15.sp,
                      color: pinkTheme,
                    )
                  ],
                ),
              ),
              const Divider(),
              SizedBox(
                height: 20.h,
              ),
              Text(
                'Other',
                style: TextStyle(
                  fontSize: 15.sp,
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
              //---------------Report----------
              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.error_outline,
                          color: const Color(0xff707070),
                          size: 20.sp,
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Text(
                          'Report',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 15.sp,
                      color: pinkTheme,
                    )
                  ],
                ),
              ),
              const Divider(),
              //-----------Need Help------
              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.messenger_outline_sharp,
                          color: const Color(0xff707070),
                          size: 20.sp,
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Text(
                          'Need Help? Contact us',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 15.sp,
                      color: pinkTheme,
                    )
                  ],
                ),
              ),
              const Divider(),
              //-----------About Pathospy-----
              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/images/p_icon.png',
                          width: 16.w,
                          height: 16.w,
                        ),
                        SizedBox(
                          width: 18.w,
                        ),
                        Text(
                          'About PathoSpy',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 15.sp,
                      color: pinkTheme,
                    )
                  ],
                ),
              ),
              const Divider(),
              //---------Help us Improve-------
              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.trending_up,
                          color: const Color(0xff707070),
                          size: 18.sp,
                        ),
                        SizedBox(
                          width: 16.w,
                        ),
                        Text(
                          'Help us Improve',
                          style: TextStyle(
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 15.sp,
                      color: pinkTheme,
                    )
                  ],
                ),
              ),
              const Divider(),
              SizedBox(
                height: 20.h,
              ),
              Text(
                'Legal',
                style: TextStyle(
                  fontSize: 15.sp,
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
              //-------Privacy Policy-----
              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Privacy Policy',
                      style: TextStyle(
                        fontSize: 11.sp,
                      ),
                    ),
                    Icon(
                      Icons.open_in_new,
                      size: 20.sp,
                    )
                  ],
                ),
              ),
              const Divider(),
              //-----------Terms & condition-------

              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Terms & Conditions',
                      style: TextStyle(
                        fontSize: 11.sp,
                      ),
                    ),
                    Icon(
                      Icons.open_in_new,
                      size: 20.sp,
                    )
                  ],
                ),
              ),
              const Divider(),
              //---------FAQ’s-----------
              GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'FAQ’s',
                      style: TextStyle(
                        fontSize: 11.sp,
                      ),
                    ),
                    Icon(
                      Icons.open_in_new,
                      size: 20.sp,
                    )
                  ],
                ),
              ),
              const Divider()
            ],
          ),
        ),
      ),
    );
  }
}
