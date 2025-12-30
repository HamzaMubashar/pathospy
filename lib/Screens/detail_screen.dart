import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/models/country.dart';
import 'package:pathospy/services/saved_country_service.dart';
import 'package:pathospy/widgets/tab_bars.dart/experience.dart';
import 'package:pathospy/widgets/tab_bars.dart/healthcare.dart';
import 'package:pathospy/widgets/tab_bars.dart/overview.dart';
import 'package:pathospy/widgets/tab_bars.dart/safety.dart';
import 'package:pathospy/widgets/tab_bars.dart/science_tech.dart';
import 'package:pathospy/widgets/tab_bars.dart/services.dart';
import 'package:pathospy/widgets/tab_bars.dart/whats_new.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.country});

  final Country country;
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  TabController? _controller;
  String cityName = "";
  double countryPositionY = 0;
  double fontsize = 16.sp;
  String countryName = "SwitzerLand";
  int selectedImageIndex = 0;
  String countryImage = "assets/images/switzerland_1.jpg";
  bool isCountryImageclicked = true;
  bool isSaved = false;
  bool isHelpful = false;

  void changeToCity(String city, String cityImage) {
    cityName = city;
    countryImage = cityImage;
    fontsize = 9.sp;
    countryPositionY = 15.h;
    _animationController.forward();
  }

  void returnToCountry() {
    setState(() {
      cityName = "";
      countryImage = "assets/images/switzerland_1.jpg";
      fontsize = 16.sp;
      countryPositionY = 0.h; // Reset position
      _animationController.reverse();
    });
  }

  Future<void> checkIfSave() async {
    final saved = await SavedCountryService().isCountrySaved(widget.country);
    setState(() {
      isSaved = saved;
    });
  }

  Future<void> checkIfHelpful() async {
    final helpful = await SavedCountryService().isCountryhelpful(widget.country);
    setState(() {
      isHelpful = helpful;
    });
  }

  Future<void> toggleSave() async {}

  @override
  void initState() {
    super.initState();
    checkIfSave();
    checkIfHelpful();
    _controller = TabController(vsync: this, length: 7);
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    // _controller!.dispose();
    _animationController.dispose();
    super.dispose();
  }

  final List<String> cities = [
    "Grindelwald ",
    "Gaurda ",
    "Molaj Pass",
    "Zurich Monument",
  ];

  List<String> citiesImage = [
    // 'assets/images/switzerland_1.jpg',
    'assets/images/switzerland_2.png',
    'assets/images/switzerland_3.png',
    'assets/images/switzerland_4.png',
    'assets/images/switzerland_5.png',
  ];
  @override
  Widget build(BuildContext context) {
    final country = widget.country;
    return SafeArea(
      child: Scaffold(
        backgroundColor: whiteTheme,
        body: Column(
          children: [
            Stack(
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: ClipRRect(
                    key: ValueKey<int>(selectedImageIndex),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(23.r),
                      bottomRight: Radius.circular(23.r),
                    ),
                    child: Image.asset(
                      countryImage,
                      width: 430.w,
                      height: 475.h,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Positioned(
                  top: 20.h,
                  left: 20.w,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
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
                Positioned(
                  right: 0.w,
                  child: Container(
                    width: 140.w,
                    height: 388.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerRight,
                        end: Alignment.centerLeft,
                        colors: [
                          Colors.black.withOpacity(0.7),
                          Colors.black.withOpacity(0),
                        ],
                      ),
                    ),
                  ),
                ),
                //Country Image    Positioned(top: 20.h,
                Positioned(
                  top: 20.h,
                  right: 20.w,
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          returnToCountry();
                          setState(() {
                            isCountryImageclicked = true;
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.only(bottom: 8.h),
                          width: 63.w,
                          height: 63.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.r),
                            border: isCountryImageclicked
                                ? Border.all(width: 1, color: pinkTheme)
                                : Border.all(
                                    width: 1, color: Colors.transparent),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15.r),
                            child: Image.asset(
                              'assets/images/switzerland_1.jpg',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Column(
                        children: List.generate(cities.length, (index) {
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedImageIndex = index;
                                isCountryImageclicked = false;
                                changeToCity(cities[index], citiesImage[index]);
                              });
                            },
                            child: Container(
                              margin: EdgeInsets.only(bottom: 8.h),
                              width: 63.w,
                              height: 63.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15.r),
                                border: isCountryImageclicked
                                    ? Border.all(width: 0)
                                    : selectedImageIndex == index
                                        ? Border.all(width: 1, color: pinkTheme)
                                        : Border.all(
                                            width: 1,
                                            color: Colors.transparent),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(15.r),
                                child: Image.asset(
                                  citiesImage[index],
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                  top: 110.h +
                      selectedImageIndex * 62, // Adjust the vertical offset
                  right: 77.0, // Adjust horizontal alignment for the eye icon
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 600),
                    transitionBuilder: (
                      Widget child,
                      Animation<double> animation,
                    ) {
                      return FadeTransition(
                        opacity: animation,
                        child: child,
                      );
                    },
                    child: isCountryImageclicked
                        ? const SizedBox()
                        : Container(
                            width: 24.w,
                            height: 24.h,
                            decoration: BoxDecoration(
                              border: Border.all(width: 1, color: Colors.black),
                              borderRadius: BorderRadius.circular(15.r),
                              color: pinkTheme,
                            ),
                            child: UnconstrainedBox(
                              child: Image.asset(
                                'assets/images/glasses_icon.png',
                                width: 16.w,
                                height: 11.h,
                                color: whiteTheme,
                              ),
                            ),
                          ),
                  ),
                ),
                Positioned(
                  bottom: 0.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 4.h),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {},
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                width: 230.w,
                                height: 34.h,
                                decoration: BoxDecoration(
                                  color: pinkTheme,
                                  borderRadius: BorderRadius.circular(9.r),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Best Airline ticket to Switzerland',
                                      style: TextStyle(
                                        fontSize: 9.sp,
                                        color: whiteTheme,
                                      ),
                                    ),
                                    Image.asset(
                                      'assets/images/flight_icon.png',
                                      width: 17.w,
                                      height: 12.h,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 5.w,
                            ),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 600),
                              transitionBuilder: (
                                Widget child,
                                Animation<double> animation,
                              ) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: child,
                                );
                              },
                              child: isCountryImageclicked
                                  ? const SizedBox()
                                  : Container(
                                      width: 90.w,
                                      height: 34.h,
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 5.w),
                                      decoration: BoxDecoration(
                                        color: greenTheme,
                                        borderRadius:
                                            BorderRadius.circular(9.r),
                                      ),
                                      child: Row(
                                        children: [
                                          Image.asset(
                                            'assets/images/temp_icon.png',
                                            width: 8.w,
                                            height: 14.h,
                                          ),
                                          SizedBox(
                                            width: 3.w,
                                          ),
                                          Text(
                                            'Temp',
                                            style: TextStyle(
                                              fontSize: 9.sp,
                                              color: whiteTheme,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 6.w,
                                          ),
                                          Text(
                                            '19\u00B0C ',
                                            style: TextStyle(
                                              fontSize: 11.sp,
                                              color: whiteTheme,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        width: 430.w,
                        height: 87.h,
                        padding: EdgeInsets.only(
                            left: 20.w, right: 20.w, top: 10.h, bottom: 0.h),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(23.r),
                            bottomRight: Radius.circular(23.r),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 24.w,
                                      height: 24.h,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(32.r),
                                      ),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(41.r),
                                        child: Image.network(
                                          country.flag,
                                          width: 21.w,
                                          height: 21.h,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 6.w,
                                    ),
                                    Stack(
                                      children: [
                                        SizedBox(
                                          width: 122.w,
                                          height: 22.h,
                                          // color: Colors.amber,
                                        ),
                                        AnimatedContainer(
                                          padding: EdgeInsets.zero,
                                          margin: EdgeInsets.zero,
                                          duration:
                                              const Duration(milliseconds: 300),
                                          transform: Matrix4.translationValues(
                                              0, countryPositionY, 0),
                                          child: AnimatedDefaultTextStyle(
                                            style: TextStyle(
                                              fontSize: fontsize,
                                              fontFamily: 'Cocogoose Pro',
                                            ),
                                            duration: const Duration(
                                                milliseconds: 300),
                                            child: SizedBox(
                                                width: 155.w,
                                                child: Text(
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    country.name)),
                                          ),
                                        ),
                                        if (cityName.isNotEmpty)
                                          AnimatedDefaultTextStyle(
                                            curve: Curves.easeInOut,
                                            style: TextStyle(
                                              fontSize: 11.sp,
                                              fontFamily: 'Cocogoose Pro',
                                            ),
                                            duration: const Duration(
                                                milliseconds: 300),
                                            child: Text(cityName),
                                          ),
                                      ],
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Row(
                                  children: [
                                    StreamBuilder<int>(
                                      stream: SavedCountryService()
                                          .getCountryViews(country.name),
                                      builder: (context, snapshot) {
                                        
                                        final totalViews = snapshot.data ?? 0;
                                        return Container(
                                          width: 80.w,
                                          height: 30.h,
                                          decoration: BoxDecoration(
                                            color: whiteTheme,
                                            borderRadius:
                                                BorderRadius.circular(15.r),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.remove_red_eye_outlined,
                                                color: pinkTheme,
                                                size: 16.sp,
                                              ),
                                              SizedBox(
                                                width: 2.w,
                                              ),
                                              Text(
                                                '$totalViews',
                                                style: TextStyle(
                                                    fontSize: 8.sp,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              SizedBox(
                                                width: 2.w,
                                              ),
                                              Text(
                                                'Views',
                                                style: TextStyle(
                                                  fontSize: 8.sp,
                                                ),
                                              )
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                     StreamBuilder<int>(
                                      stream: SavedCountryService()
                                          .getHelpulCountries(country.name),
                                      builder: (context, snapshot) {
                                        
                                        final totalhelpful = snapshot.data ?? 0;
                                        return Container(
                                      height: 30.h,
                                      width: 120.w,
                                      decoration: BoxDecoration(
                                        color: whiteTheme,
                                        borderRadius:
                                            BorderRadius.circular(15.r),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            'assets/images/like_icon.png',
                                            width: 12.w,
                                            height: 12.h,
                                          ),
                                          SizedBox(
                                            width: 2.w,
                                          ),
                                          Text(
                                            '$totalhelpful',
                                            style: TextStyle(
                                                fontSize: 8.sp,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          SizedBox(
                                            width: 4.w,
                                          ),
                                          Text(
                                            'Find it helpful',
                                            style: TextStyle(
                                              fontSize: 8.sp,
                                            ),
                                          )
                                        ],
                                      ),
                                    );
                                      },
                                    ),
                                    
                                  ],
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Column(
                                  children: [
                                    Container(
                                      width: 24.w,
                                      height: 24.h,
                                      decoration: BoxDecoration(
                                        color: whiteTheme,
                                        borderRadius:
                                            BorderRadiusDirectional.circular(
                                                15.r),
                                      ),
                                      child: UnconstrainedBox(
                                        child: Image.asset(
                                          'assets/images/dislike_icon.png',
                                          width: 12.w,
                                          height: 12.h,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    Text(
                                      'Unhelpful',
                                      style: TextStyle(
                                        fontSize: 9.sp,
                                        color: whiteTheme,
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  width: 30.w,
                                ),
                                Column(
                                  children: [
                                    GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () async{
                                          if (isHelpful) {
                                          await SavedCountryService()
                                              .deleteHelpfulCountry(widget.country);
                                            await SavedCountryService().decrementCountryView(widget.country);
                                        } else {
                                          await SavedCountryService().saveHelpfulCountry(widget.country);
                                          await SavedCountryService()
                                              .incrementHelpFulCountries(widget.country);
                                        }

                                        setState(() {
                                          isHelpful = !isHelpful;
                                        });
                                      },
                                      child: Container(
                                        width: 24.w,
                                        height: 24.h,
                                        decoration: BoxDecoration(
                                          color: whiteTheme,
                                          borderRadius:
                                              BorderRadiusDirectional.circular(
                                                  15.r),
                                        ),
                                        child:  isHelpful
                                            ? Icon(
                                                Icons.thumb_up,
                                                color: greenTheme,
                                                size: 16.sp,
                                              )
                                            : Icon(
                                                Icons.thumb_up_alt_outlined,
                                                color: greenTheme,
                                                size: 16.sp,
                                              ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    Text(
                                      'Helpful',
                                      style: TextStyle(
                                        fontSize: 9.sp,
                                        color: whiteTheme,
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  width: 17.w,
                                ),
                                Column(
                                  children: [
                                    GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () async {
                                        if (isSaved) {
                                          await SavedCountryService()
                                              .unSaveCountry(widget.country);
                                        } else {
                                          await SavedCountryService()
                                              .saveCountry(widget.country);
                                        }

                                        setState(() {
                                          isSaved = !isSaved;
                                        });
                                      },
                                      child: Container(
                                        width: 24.w,
                                        height: 24.h,
                                        decoration: BoxDecoration(
                                          color: whiteTheme,
                                          borderRadius:
                                              BorderRadiusDirectional.circular(
                                                  15.r),
                                        ),
                                        child: isSaved
                                            ? Icon(
                                                Icons.bookmark,
                                                color: greenTheme,
                                                size: 16.sp,
                                              )
                                            : Icon(
                                                Icons.bookmark_outline,
                                                color: greenTheme,
                                                size: 16.sp,
                                              ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 2.h,
                                    ),
                                    Text(
                                      'Save',
                                      style: TextStyle(
                                        fontSize: 9.sp,
                                        color: whiteTheme,
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // --------------TABBARS-------------------
            TabBar(
                isScrollable: true,
                controller: _controller,
                labelColor: pinkTheme,
                unselectedLabelColor: Colors.black,
                indicatorColor: pinkTheme,
                labelStyle: TextStyle(fontSize: 9.sp),
                dividerColor: whiteTheme,
                tabAlignment: TabAlignment.center,
                labelPadding: EdgeInsets.only(
                    left: 10.w, right: 10.w, top: 16.h, bottom: 5.h),
                tabs: const [
                  Text(
                    'Overview',
                  ),
                  Text(
                    'Science & Tech',
                  ),
                  Text(
                    'Healthcare',
                  ),
                  Text(
                    'Safety',
                  ),
                  Text(
                    'Services',
                  ),
                  Text(
                    'Whats New',
                  ),
                  Text(
                    'Experience',
                  ),
                ]),
            Expanded(
              child: TabBarView(
                controller: _controller,
                children: [
                  Overview(
                    country: country,
                  ),
                  ScienceTech(
                    country: country,
                  ),
                  Healthcare(
                    country: country,
                  ),
                  Safety(
                    country: country,
                  ),
                  Services(
                    country: country,
                  ),
                  const WhatsNew(),
                  Experience(country: country,),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
