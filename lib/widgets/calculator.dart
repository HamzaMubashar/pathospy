import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String chf = '';
  String pkr = '';

  // Method to handle button click
  void onButtonClick(String value, String type) {
    setState(() {
      if (value == 'C') {
        chf = '';
        pkr = '';
      } else {
        if (type == 'CHF') {
          chf += value;
        } else if (type == 'PKR') {
          pkr += value;
        }
      }
    });
  }

  Widget buildButton(String value, String type) {
    return GestureDetector(
      onTap: () {
        onButtonClick(value, type);
      },
      child: Container(
        width: 88.w,
        height: 64.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: whiteTheme,
          borderRadius: BorderRadius.circular(9.r),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 4,
            )
          ],
        ),
        child: Text(
          value,
          style: TextStyle(fontSize: 14.sp),
        ),
      ),
    );
  }

  Widget zeroButton(String value, String type) {
    return GestureDetector(
      onTap: () {
        onButtonClick(value, type);
      },
      child: Container(
        width: 186.w,
        height: 64.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: whiteTheme,
          borderRadius: BorderRadius.circular(9.r),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 4,
            )
          ],
        ),
        child: Text(
          value,
          style: TextStyle(fontSize: 14.sp),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 430.w,
      decoration: BoxDecoration(
        color: whiteTheme,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(60.r),
          topRight: Radius.circular(60.r),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 30.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(
                      Icons.arrow_back,
                      size: 20.sp,
                      color: pinkTheme,
                    ),
                  ),
                  SizedBox(
                    width: 90.w,
                  ),
                  Text(
                    'Currency Conversion',
                    style: TextStyle(fontSize: 12.sp),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Row(
                children: [
                  Text(
                    'CHF',
                    style: TextStyle(fontSize: 12.sp),
                  ),
                  SizedBox(
                    width: 15.w,
                  ),
                  Container(
                    width: 284.w,
                    height: 55.h,
                    decoration: BoxDecoration(
                      color: whiteTheme,
                      borderRadius: BorderRadius.circular(9.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 4,
                        )
                      ],
                    ),
                    child: TextField(
                      textAlign: TextAlign.end,
                      controller: TextEditingController(text: chf),
                      readOnly: true,
                      style: TextStyle(fontSize: 14.sp),
                      decoration: InputDecoration(
                        hintStyle: TextStyle(
                          fontSize: 14.sp,
                          color: pinkTheme,
                          height: 1.4.h,
                        ),
                        fillColor: whiteTheme,
                        filled: true,
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.all(
                            Radius.circular(9.r),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 5.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Row(
                children: [
                  Text(
                    'PKR',
                    style: TextStyle(fontSize: 12.sp),
                  ),
                  SizedBox(
                    width: 15.w,
                  ),
                  Container(
                    width: 284.w,
                    height: 55.h,
                    decoration: BoxDecoration(
                      color: whiteTheme,
                      borderRadius: BorderRadius.circular(9.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 4,
                        )
                      ],
                    ),
                    child: TextField(
                      textAlign: TextAlign.end,
                      controller: TextEditingController(text: pkr),
                      readOnly: true,
                      style: TextStyle(fontSize: 14.sp),
                      decoration: InputDecoration(
                        hintStyle: TextStyle(
                          fontSize: 14.sp,
                          color: pinkTheme,
                          height: 1.4.h,
                        ),
                        fillColor: whiteTheme,
                        filled: true,
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.all(
                            Radius.circular(9.r),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 61.w),
              child: GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                childAspectRatio: 1.5,
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                padding: const EdgeInsets.all(10),
                children: [
                  buildButton("1", 'CHF'),
                  buildButton("2", 'CHF'),
                  buildButton("3", 'CHF'),
                  buildButton("4", 'CHF'),
                  buildButton("5", 'CHF'),
                  buildButton("6", 'CHF'),
                  buildButton("7", 'CHF'),
                  buildButton("8", 'CHF'),
                  buildButton("9", 'CHF'),
                  buildButton("C", 'CHF'),
                  buildButton("0", 'CHF'),
                  buildButton(".", 'CHF'),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  double chfValue = double.parse(chf);
                  double conversionRate = 307.5;
                  double pkrValue = chfValue * conversionRate;
                  pkr = pkrValue.toStringAsFixed(2);
                });
              },
              child: Container(
                width: 284.w,
                height: 64.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xffD8D8D8).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(9.r),
                ),
                child: Text(
                  'Calculate',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: greenTheme,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
          ],
        ),
      ),
    );
  }
}
