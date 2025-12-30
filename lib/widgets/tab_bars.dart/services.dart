

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/models/country.dart';
import 'package:pathospy/widgets/navigation_rail.dart/car_rental.dart';
import 'package:pathospy/widgets/navigation_rail.dart/find_hotel.dart';
import 'package:pathospy/widgets/navigation_rail.dart/food_delivery.dart';
import 'package:pathospy/widgets/navigation_rail.dart/online_stores.dart';
import 'package:pathospy/widgets/navigation_rail.dart/public_transport.dart';
import 'package:pathospy/widgets/navigation_rail.dart/shop_areas.dart';
import 'package:pathospy/widgets/navigation_rail.dart/sim_network.dart';
import 'package:pathospy/widgets/navigation_rail.dart/taxi_service.dart';

class Services extends StatefulWidget {
  final Country country;
  const Services({super.key,required this.country});

  @override
  State<Services> createState() => _ServicesState();
}

class _ServicesState extends State<Services> {
  
  int _selectedIndex = 0;

  // 0 is the first tab

  final List<String> categories = [
    'Taxi Services',
    'Food Delivery',
    'Car Rental',
    'Public Transport',
    'Find Hotel',
    'Sim Network',
    'Shopping Areas',
    'Online Stores'
  ];
  
 
  
  @override
  Widget build(BuildContext context) {
     final List<Widget> categoryContent = [
    TaxiService(country:widget.country ),
    FoodDelivery(country: widget.country,),
    CarRental(country: widget.country,),
    PublicTransport(country: widget.country,),
    FindHotel(country : widget.country),
    SimNetwork(country: widget.country,),
    const ShopAreas(),
    OnlineStores(country: widget.country,),
  ];
    return Row(
      children: [
        SingleChildScrollView(
          child: Column(
            children: List.generate(8, (index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                child: Container(
                  color: Colors.grey.withOpacity(0.15),
                  width: 87.w,
                  height: 49.h,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: _selectedIndex == index
                          ? Colors.white
                          : Colors.transparent,
                      border: Border(
                        left: BorderSide(
                          color: _selectedIndex == index
                              ? greenTheme
                              : Colors.transparent,
                          width: 4,
                        ),
                      ),
                    ),
                    child: Text(
                      categories[index],
                      style: TextStyle(
                        fontSize: 9.sp,
                        color:
                            _selectedIndex == index ? greenTheme : Colors.black,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        Expanded(
          child: categoryContent[_selectedIndex],
        ),
      ],
    );
  }
}
