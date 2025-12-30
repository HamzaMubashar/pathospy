import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/widgets/shop_product.dart/onSale.dart';
import 'package:pathospy/widgets/shop_product.dart/product.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<Widget> categories = [
    const Onsale(),
    const Product(),
  ];
  List items = [0, 1];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGreenThem,
      appBar: AppBar(
        backgroundColor: whiteTheme,
        elevation: 4.0,
        shadowColor: Colors.grey.withOpacity(0.5),
        title: Text(
          'Shop',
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
            child: Row(
              children: [
                Container(
                  width: 17.w,
                  height: 17.h,
                  decoration: BoxDecoration(
                    color: whiteTheme,
                    borderRadius: BorderRadius.circular(15.r),
                    boxShadow: [
                      BoxShadow(
                          color: greenTheme.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 4)
                    ],
                  ),
                  child: Icon(
                    Icons.question_mark,
                    size: 12.sp,
                    color: greenTheme,
                  ),
                ),
                SizedBox(
                  width: 10.sp,
                ),
                Text(
                  'Help',
                  style: TextStyle(fontSize: 11.sp),
                )
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 20.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    width: 287.w,
                    height: 45.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14.r),
                      boxShadow: [
                        BoxShadow(
                          color: pinkTheme.withOpacity(0.15),
                          spreadRadius: 2,
                          blurRadius: 5,
                        )
                      ],
                    ),
                    child: TextFormField(
                      style: TextStyle(fontSize: 14.sp),
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: TextStyle(
                          fontSize: 14.sp,
                          color: pinkTheme,
                          height: 1.4.h,
                        ),
                        fillColor: whiteTheme,
                        filled: true,
                        suffixIcon: GestureDetector(
                          onTap: () {},
                          child: UnconstrainedBox(
                            child: Container(
                              width: 35.w,
                              height: 35.h,
                              decoration: BoxDecoration(
                                color: const Color(0xffFFF3FD),
                                borderRadius: BorderRadius.circular(14.r),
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
                    width: 5.w,
                  ),
                  Stack(
                    children: [
                      SizedBox(
                        width: 49.w,
                        height: 49.h,
                      ),
                      Positioned(
                        bottom: 0.h,
                        left: 0.w,
                        child: Container(
                          width: 44.w,
                          height: 44.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14.r),
                            boxShadow: [
                              BoxShadow(
                                color: greenTheme.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 5,
                              )
                            ],
                          ),
                          child: Icon(
                            Icons.favorite_outline,
                            color: greenTheme,
                            size: 20.sp,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 0.h,
                        right: 0.w,
                        child: Container(
                          width: 20.w,
                          height: 20.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: greenTheme,
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          child: Text(
                            '3',
                            style:
                                TextStyle(fontSize: 11.sp, color: whiteTheme),
                          ),
                        ),
                      )
                    ],
                  ),
                  Stack(
                    children: [
                      SizedBox(
                        width: 49.w,
                        height: 49.h,
                      ),
                      Positioned(
                        bottom: 0.h,
                        left: 0.w,
                        child: Container(
                          width: 44.w,
                          height: 44.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14.r),
                            boxShadow: [
                              BoxShadow(
                                color: pinkTheme.withOpacity(0.15),
                                spreadRadius: 2,
                                blurRadius: 5,
                              )
                            ],
                          ),
                          child: UnconstrainedBox(
                            child: Image.asset(
                              'assets/images/cart_icon.png',
                              width: 15.w,
                              height: 15.h,
                              color: pinkTheme,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 0.h,
                        right: 0.w,
                        child: Container(
                          width: 20.w,
                          height: 20.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: pinkTheme,
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          child: Text(
                            '1',
                            style:
                                TextStyle(fontSize: 11.sp, color: whiteTheme),
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 681.h,
              child: ListView.builder(
                  padding: EdgeInsets.only(left: 20.w, right: 10.w),
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return Row(
                      children: [
                        Container(
                          width: 330.w,
                          padding: EdgeInsets.symmetric(
                              vertical: 10.h, horizontal: 10.w),
                          margin: EdgeInsets.symmetric(vertical: 17.h),
                          decoration: BoxDecoration(
                            color: whiteTheme,
                            borderRadius: BorderRadius.circular(14.r),
                            boxShadow: [
                              BoxShadow(
                                color: pinkTheme.withOpacity(0.15),
                                spreadRadius: 2,
                                blurRadius: 5,
                              ),
                            ],
                          ),
                          child: categories[index],
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                      ],
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
