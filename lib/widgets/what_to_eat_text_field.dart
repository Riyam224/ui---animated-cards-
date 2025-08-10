
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meal_anim/core/widgets/custom_text_field.dart';

class WhatDoEatTextField extends StatelessWidget {
  const WhatDoEatTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 265.h,
      left: 0,
      right: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Material(
          elevation: 6, // Shadow depth
          shadowColor: Colors.black, // Shadow color
          borderRadius: BorderRadius.circular(28.r),
          child: CustomTextField(
            controller: TextEditingController(),
            hintText: 'What do you want to eat ',
          ),
        ),
      ),
    );
  }
}
