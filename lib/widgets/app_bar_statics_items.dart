import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meal_anim/widgets/app_bar_statics_item.dart';

class AppBarStaticsItems extends StatelessWidget {
  const AppBarStaticsItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 200.h,
      left: 20.w,
      right: 20.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          AppBarStatics(value: 186, title: 'Buy'),
          AppBarStatics(value: 80, title: 'Voucher'),
          AppBarStatics(value: 18, title: 'Orders'),
        ],
      ),
    );
  }
}
