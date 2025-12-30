import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/models/country.dart';

class ScienceTech extends StatelessWidget {
  const ScienceTech({super.key,required this.country});
  final Country country;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            alignment: Alignment.centerLeft,
            margin: EdgeInsets.only(top: 15.h),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            color: Colors.grey.withOpacity(0.15),
            width: 430.w,
            height: 42.h,
            child: Text(
              'Role of science in ${country.name} today',
              style: TextStyle(fontSize: 9.sp),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
            child:country.scienceTech.isEmpty  ? Center(child: Text('No Data',style: TextStyle(fontSize:9.sp ),)) :Text(
              country.scienceTech,
              style: TextStyle(fontSize:9.sp ),
            ),
          ),
        ],
      ),
    );
  }
}
