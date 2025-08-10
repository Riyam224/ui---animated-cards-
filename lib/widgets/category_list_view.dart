import 'package:flutter/material.dart';

import 'package:meal_anim/core/styles/app_colors.dart';
import 'package:meal_anim/widgets/category_item.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({
    super.key,
    required this.categories,
    required this.height,
  });

  final List<Map<String, dynamic>> categories;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,

      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (BuildContext context, int index) {
          bool isSecond = index == 1;
          return Padding(
            padding: const EdgeInsets.only(left: 20),
            child: FoodCategoryCard(
              bgColor: isSecond ? AppColors.primaryColor : AppColors.bgColor,
              iconPath: categories[index]['iconPath'],
              label: categories[index]['label'],
            ),
          );
        },
      ),
    );
  }
}
