import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/models/country.dart';

class SimNetwork extends StatelessWidget {
  final Country country;
  const SimNetwork({super.key,required this.country});

 
  @override
  Widget build(BuildContext context) {
    final SimNetwork = (country.simNetworks as List<dynamic>? ?? [])
        .map((e) => e.toString())
        .toList();
    return Container(
        padding:
            EdgeInsets.only(right: 20.w, left: 40.w, top: 10.h, bottom: 10.h),
        child: ListView.builder(
          itemCount: SimNetwork.length,
          itemBuilder: (contxt, index) {

            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40.w,
                          height: 40.h,
                          margin: EdgeInsets.only(left: 5.w, top: 5.h),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9.r),
                            color: whiteTheme,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.4),
                                spreadRadius: 1,
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(9.r),
                            child: Image.asset(
                              'assets/images/switzerland_5.png',
                              width: 40.w,
                              height: 40.h,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 7.w,
                        ),
                        Text(
                          SimNetwork[index],
                          style: TextStyle(fontSize: 9.sp),
                        ),
                      ],
                    ),
                    Image.asset(
                      'assets/images/appstore_icon.png',
                      width: 22.w,
                      height: 22.h,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
                const Divider(),
              ],
            );
          },
        ));
  }
}
