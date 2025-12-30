import 'package:flutter/material.dart';
import 'package:pathospy/Screens/loadingPage.dart';
import 'package:pathospy/Screens/login.dart';

import 'package:pathospy/Screens/main_screen.dart';
import '../services/auth_service.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key});

 
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(valueListenable: authServices, builder: (context,authServices,child){
      return StreamBuilder(stream: authServices.authStateChange, builder: (context,snapshot){
        Widget widget;
        if(snapshot.connectionState == ConnectionState.waiting)
        {
          widget = const Loadingpage();
        }else if(snapshot.hasData){
          widget = MainScreen();
        }else{
          widget = const LoginScreen() ;
        }
        return  widget;
      });
    });
  }
}