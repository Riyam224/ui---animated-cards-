
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppBarStatics extends StatelessWidget {
  const AppBarStatics({super.key, required this.value, required this.title});
  final num value;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value.toString(),
          style: TextStyle(color: Colors.white, fontSize: 16.sp),
        ),
        Text(
          title,
          style: TextStyle(color: Colors.white, fontSize: 16.sp),
        ),
      ],
    );
  }
}
