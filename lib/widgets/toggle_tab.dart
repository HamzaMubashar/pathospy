import 'package:flutter/material.dart';
import 'package:flutter_toggle_tab/flutter_toggle_tab.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';

class ToggleTab extends StatefulWidget {
  final String lable1;
  final String lable2;
  const ToggleTab(this.lable1, this.lable2, {super.key});

  @override
  State<ToggleTab> createState() => _ToggleTabState();
}

class _ToggleTabState extends State<ToggleTab> {
  final ValueNotifier<int> tabIndexUpdateProgrammatically = ValueNotifier(0);

  int _selectedIndex = 0; 

  @override
  Widget build(BuildContext context) {
    return FlutterToggleTab(
      borderRadius: 6.r,
      width: 25.w,
      height: 25.h,
      unSelectedBackgroundColors: const [Color(0xffEBEBEB)],
      selectedBackgroundColors: [
        pinkTheme,
      ],
      labels: [widget.lable1, widget.lable2],
      unSelectedTextStyle:
          TextStyle(fontSize: 10.sp, color: Colors.black),
      selectedTextStyle: TextStyle(fontSize: 10.sp, color: Colors.white),
      selectedLabelIndex: (index) {
        setState(() {
         _selectedIndex = index;
        });
      
      },
      selectedIndex: _selectedIndex,
    );
  }
}
