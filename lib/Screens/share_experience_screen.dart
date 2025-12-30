import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_toggle_tab/flutter_toggle_tab.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/experience_screen.dart';
import 'package:pathospy/models/country.dart';
import 'package:pathospy/services/auth_service.dart';
import 'package:pathospy/services/countries_service.dart';
import 'package:pathospy/services/experience_service.dart';
import 'package:pathospy/services/user_service.dart';
import 'package:pathospy/widgets/toggle_tab.dart';
import 'package:pathospy/widgets/transiton_route.dart';

class ShareExperienceScreen extends StatefulWidget {
  const ShareExperienceScreen({super.key});

  @override
  State<ShareExperienceScreen> createState() => _ShareExperienceScreenState();
}

class _ShareExperienceScreenState extends State<ShareExperienceScreen> {
  String username = '';
  String email = '';
  String searchQuery = "";
  String SelectCountryName = '';
  String SelectCountryIcon = '';
  int selectedIndex = 0;
  TextEditingController storyController = TextEditingController();

  late Future<List<Country>> futureCountries;

  final ImagePicker picker = ImagePicker();
  List<File?> images = List<File?>.filled(5, null);

  final CountryService countryService = CountryService();
  List<Country> allCountries = [];
  List<Country> filteredCountries = [];

  Future<void> imagePicked(int index) async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        images[index] = File(pickedFile.path);
      });
    }
  }

  Future<void> getUserData() async {
    String uid = authServices.value.currentUser!.uid;
    var data = await userService.value.getUserData(uid: uid);

    if (data != null) {
      username = data['username'] ?? '';
      email = data['email'] ?? '';
      setState(() {});
    } else {
      username = 'Unknow';
      setState(() {});
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    futureCountries = CountryService().fetchCountries();
    loadCountries();
    getUserData();
    super.initState();
  }

  Future<void> loadCountries() async {
    final countries = await countryService.fetchCountries();
    countries.sort((a, b) => a.name.compareTo(b.name));
    setState(() {
      allCountries = countries;
      filteredCountries = countries;
    });
  }

  void filterCountries(String query) {
    setState(() {
      searchQuery = query;
      filteredCountries = allCountries
          .where((country) =>
              country.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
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

  void submitExperience() async {
    try {
      // List<String> downloadUrl = await experienceService.value.uploadImages(images);

      await experienceService.value.addExperience(
        uid: authServices.value.currentUser!.uid,
        username: username,
        email: email,
        story: storyController.text.trim(),
        // imageFiles: downloadUrl,
        countryName: SelectCountryName,
        countryIcon: SelectCountryIcon,
        anonymous: selectedIndex == 1,
      );

      _showSnackBar('Experience added successfully',
          backgroundColor: lightGreenThem);
    } catch (e) {
      _showSnackBar('Failed: $e', backgroundColor: lightGreenThem);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: lightGreenThem,
        appBar: AppBar(
          backgroundColor: whiteTheme,
          elevation: 4,
          shadowColor: Colors.grey.withOpacity(0.5),
          title: Text(
            'Experience',
            style: TextStyle(
              fontSize: 12.sp,
              color: greenTheme,
            ),
          ),
          automaticallyImplyLeading: false,
          centerTitle: true,
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back,
              color: greenTheme,
              size: 22.sp,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Column(
              children: [
                Container(
                  width: 390.w,
                  height: 224.h,
                  padding:
                      EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                  decoration: BoxDecoration(
                    color: whiteTheme,
                    borderRadius: BorderRadius.circular(14.r),
                    boxShadow: [
                      BoxShadow(
                        color: pinkTheme.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Attach Pictures',
                        style: TextStyle(
                          fontSize: 11.sp,
                        ),
                      ),
                      Text(
                        'Share unto 5 pictures',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: const Color(0xff8D8D8D),
                        ),
                      ),
                      SizedBox(
                        height: 16.h,
                      ),
                      SizedBox(
                        height: 151.h,
                        child: ListView.builder(
                            itemCount: 5,
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => imagePicked(index),
                                child: Container(
                                  margin: EdgeInsets.only(right: 5.w),
                                  width: 70.w,
                                  height: 152.h,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(7.r),
                                    color: const Color(0xffF2F2F2),
                                  ),
                                  child: images[index] != null
                                      ? ClipRRect(
                                          borderRadius:
                                              BorderRadiusGeometry.circular(
                                                  7.r),
                                          child: Image.file(
                                            images[index]!,
                                            fit: BoxFit.cover,
                                          ),
                                        )
                                      : Icon(
                                          Icons.add,
                                          size: 20.sp,
                                        ),
                                ),
                              );
                            }),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 8.h,
                ),
                Container(
                  width: 390.w,
                  height: 520.h,
                  padding:
                      EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                  decoration: BoxDecoration(
                    color: whiteTheme,
                    borderRadius: BorderRadius.circular(14.r),
                    boxShadow: [
                      BoxShadow(
                        color: pinkTheme.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 39.w,
                            height: 39.h,
                            decoration: BoxDecoration(
                              color: greenTheme,
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Icon(
                              Icons.person,
                              size: 22.sp,
                            ),
                          ),
                          SizedBox(
                            width: 6.w,
                          ),
                          Text(
                            username,
                            style: TextStyle(
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 15.h,
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(31.r),
                                  topRight: Radius.circular(31.r),
                                ),
                              ),
                              builder: (BuildContext context) {
                                return Container(
                                  width: 430.w,
                                  height: 650.h,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 21.w, vertical: 13.h),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        width: 390.w,
                                        height: 52.h,
                                        child: TextFormField(
                                          onChanged: filterCountries,
                                          style: TextStyle(fontSize: 14.sp),
                                          decoration: InputDecoration(
                                            hintText: 'Where are you going?',
                                            hintStyle: TextStyle(
                                              fontSize: 14.sp,
                                              color: pinkTheme,
                                              height: 1.4.h,
                                            ),
                                            fillColor: whiteTheme,
                                            filled: true,
                                            suffixIcon: GestureDetector(
                                              onTap: () {
                                                filterCountries;
                                              },
                                              child: UnconstrainedBox(
                                                child: Container(
                                                  width: 35.w,
                                                  height: 35.h,
                                                  decoration: BoxDecoration(
                                                    color:
                                                        const Color(0xffFFF3FD),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14.r),
                                                  ),
                                                  child: UnconstrainedBox(
                                                    child: Image.asset(
                                                      'assets/images/search_icon.png',
                                                      width: 15.w,
                                                      height: 15.h,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            border: OutlineInputBorder(
                                              borderSide: BorderSide.none,
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(14.r),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 12.h,
                                      ),
                                      SizedBox(
                                        height: 560.h,
                                        child: FutureBuilder<List<Country>>(
                                            future: futureCountries,
                                            builder: (context, snapshot) {
                                              if (snapshot.connectionState ==
                                                  ConnectionState.waiting) {
                                                return const Center(
                                                    child:
                                                        CircularProgressIndicator(
                                                  color: Colors.black,
                                                ));
                                              } else if (snapshot.hasError) {
                                                return Center(
                                                    child: Text(
                                                        "Error: ${snapshot.error}"));
                                              } else if (!snapshot.hasData ||
                                                  snapshot.data!.isEmpty) {
                                                return const Center(
                                                  child: Text(
                                                      "No countries found"),
                                                );
                                              } else {
                                                final countries =
                                                    searchQuery.isEmpty
                                                        ? allCountries
                                                        : filteredCountries;

                                                return ListView.builder(
                                                    itemCount: countries.length,
                                                    itemBuilder:
                                                        (context, index) {
                                                      final country =
                                                          countries[index];
                                                      return Column(
                                                        children: [
                                                          GestureDetector(
                                                            behavior:
                                                                HitTestBehavior
                                                                    .opaque,
                                                            onTap: () {
                                                              Navigator.pop(
                                                                  context);
                                                              setState(() {
                                                                SelectCountryIcon =
                                                                    country
                                                                        .flag;
                                                                SelectCountryName =
                                                                    country
                                                                        .name;
                                                              });
                                                            },
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Row(
                                                                  children: [
                                                                    Image
                                                                        .network(
                                                                      country
                                                                          .flag,
                                                                      width:
                                                                          26.w,
                                                                      height:
                                                                          26.w,
                                                                    ),
                                                                    SizedBox(
                                                                      width:
                                                                          10.w,
                                                                    ),
                                                                    SizedBox(
                                                                      width:
                                                                          311.w,
                                                                      child:
                                                                          Text(
                                                                        overflow:
                                                                            TextOverflow.ellipsis,
                                                                        country
                                                                            .name,
                                                                        style:
                                                                            TextStyle(
                                                                          fontSize:
                                                                              12.sp,
                                                                          color:
                                                                              Colors.black,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                // Icon(
                                                                //   Icons.arrow_forward,
                                                                //   size: 20.sp,
                                                                //   color: Colors.black,
                                                                // )
                                                              ],
                                                            ),
                                                          ),
                                                          const Divider()
                                                        ],
                                                      );
                                                    });
                                              }
                                            }),
                                      ),
                                    ],
                                  ),
                                );
                              });
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Select Country',
                              style: TextStyle(
                                fontSize: 11.sp,
                              ),
                            ),
                            Row(children: [
                              ClipRRect(
                                borderRadius:
                                    BorderRadiusGeometry.circular(25.r),
                                child: SelectCountryIcon.isNotEmpty
                                    ? Image.network(
                                        SelectCountryIcon,
                                        width: 19.w,
                                        height: 19.h,
                                        fit: BoxFit.cover,
                                      )
                                    : null,
                              ),
                              SizedBox(
                                width: 5.w,
                              ),
                              Text(
                                SelectCountryName,
                                style: TextStyle(
                                  fontSize: 9.sp,
                                ),
                              ),
                              SizedBox(
                                width: 20.w,
                              ),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 15.sp,
                                color: pinkTheme,
                              )
                            ]),
                          ],
                        ),
                      ),
                      const Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Post anonymous',
                                style: TextStyle(fontSize: 9.sp),
                              ),
                              Text(
                                selectedIndex == 0
                                    ? 'You are posting as yourself'
                                    : 'You are posting anonymously',
                                style: TextStyle(
                                  fontSize: 9.sp,
                                  color: const Color(0xff6C6C6C),
                                ),
                              ),
                            ],
                          ),
                          FlutterToggleTab(
                            borderRadius: 6.r,
                            width: 25.w,
                            height: 25.h,
                            unSelectedBackgroundColors: const [
                              Color(0xffEBEBEB)
                            ],
                            selectedBackgroundColors: [
                              pinkTheme,
                            ],
                            labels: const ['No', 'Yes'],
                            unSelectedTextStyle:
                                TextStyle(fontSize: 10.sp, color: Colors.black),
                            selectedTextStyle:
                                TextStyle(fontSize: 10.sp, color: Colors.white),
                            selectedLabelIndex: (index) {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            selectedIndex: selectedIndex,
                          ),
                        ],
                      ),
                      const Divider(),
                      SizedBox(
                        height: 30.h,
                      ),
                      TextFormField(
                        controller: storyController,
                        maxLines: 22,
                        style: TextStyle(fontSize: 9.sp),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.zero,
                          hintText: 'type here',
                          hintStyle: TextStyle(fontSize: 9.sp, height: 0.010.h),
                          // fillColor: Colors.white,
                          // filled: true,
                          border: const OutlineInputBorder(
                            // borderRadius:
                            //     BorderRadius.all(Radius.circular(12)),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    submitExperience();
                   Navigator.pop(context);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    width: 390.w,
                    height: 47.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: pinkTheme,
                    ),
                    child: const Text(
                      'POST EXPERIENCE',
                      style: TextStyle(
                        fontSize: 14,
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
