import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meal_anim/core/styles/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String? hintText;

  final double? width;

  final TextEditingController? controller;
  final String? Function(String?)? validator;
  const CustomTextField({
    super.key,
    this.hintText,

    this.width,

    this.controller,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 331.w,
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        autofocus: false,
        cursorColor: AppColors.primaryColor,
        decoration: InputDecoration(
          hintText: hintText ?? "",
          hintStyle: TextStyle(
            fontSize: 20.sp,
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w500,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 18.w,
            vertical: 15.h,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28.r),
            borderSide: BorderSide(color: AppColors.primaryColor, width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28.r),
            borderSide: BorderSide(color: Colors.transparent),
          ),
          filled: true,
          fillColor: AppColors.bgColor,
          prefixIcon: Padding(
            padding: EdgeInsets.only(left: 13.w),
            child: Icon(
              Icons.search,
              color: AppColors.primaryColor,
              size: 30.sp,
            ),
          ),
        ),
      ),
    );
  }
}
