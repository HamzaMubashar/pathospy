import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/models/country.dart';
import 'package:url_launcher/url_launcher.dart';


class FindHotel extends StatelessWidget {
  final Country country;
  const FindHotel({super.key,required this.country});
  // final List<String> title = [
  //   'Agoda',
  //   'Airbnb',
  // ];
  Future<void> openWebsite(String url) async{
    final Uri uri = Uri.parse(url);
    if(!await launchUrl(uri, mode: LaunchMode.externalApplication)){
      throw Exception('Could not Launch $url');
    }
  }
  @override
  Widget build(BuildContext context) {
    // Extract apps list
    final hotelsApps = (country.hotels['apps'] as List<dynamic>? ?? [])
        .map((e) => e.toString())
        .toList();

// Extract websites list
    final hotelsWebsites = (country.hotels['websites'] as List<dynamic>? ?? [])
        .map((e) => e.toString())
        .toList();
    return Container(
        padding:
            EdgeInsets.only(right: 20.w, left: 40.w, top: 10.h, bottom: 10.h),
        child: ListView.builder(
          itemCount: hotelsApps.length,
          itemBuilder: (contxt, index) {
            final apps = hotelsApps[index];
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
                              'assets/images/switzerland_4.png',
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
                          apps,
                          style: TextStyle(fontSize: 9.sp),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                         if(hotelsWebsites[index].isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            openWebsite(hotelsWebsites[index]);
                          },
                          child: Image.asset(
                            'assets/images/browse_icon.png',
                            width: 24.w,
                            height: 24.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 5.w,),
                        Image.asset(
                          'assets/images/appstore_icon.png',
                          width: 22.w,
                          height: 22.h,
                          fit: BoxFit.cover,
                        ),
                      ],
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
