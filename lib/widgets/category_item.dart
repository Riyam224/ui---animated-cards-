
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:meal_anim/core/styles/app_colors.dart';

class FoodCategoryCard extends StatelessWidget {
  final String iconPath;
  final String label;
  final Color bgColor;

  const FoodCategoryCard({
    super.key,
    required this.iconPath,
    required this.label,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 80.h,
          width: 80.h,
          alignment: Alignment.center, // centers child
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(18.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.secondaryColor,
                offset: const Offset(0, 2),
                blurRadius: 1,
              ),
            ],
          ),
          child: SvgPicture.asset(
            iconPath,
            width: 50.w,
            height: 50.h,
            fit: BoxFit.contain,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          label,
          style: TextStyle(
            color: const Color(0xFF7BA05B),
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
