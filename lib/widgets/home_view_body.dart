// ignore_for_file: non_constant_identifier_names, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meal_anim/food_model.dart';
import 'package:meal_anim/widgets/app_bar_icon.dart';
import 'package:meal_anim/core/styles/app_colors.dart';
import 'package:meal_anim/widgets/app_bar_statics_items.dart';
import 'package:meal_anim/widgets/category_list_view.dart';
import 'package:meal_anim/widgets/user_info.dart';
import 'package:meal_anim/widgets/what_to_eat_text_field.dart';

class HomeViewBody extends StatelessWidget {
  HomeViewBody({super.key});

  List<Map<String, dynamic>> categories = [
    {'iconPath': 'assets/categories/burger.svg', 'label': 'burger'},
    {'iconPath': 'assets/categories/salad.svg', 'label': 'salad'},
    {'iconPath': 'assets/categories/drink.svg', 'label': 'drinks'},
    {'iconPath': 'assets/categories/noodles.svg', 'label': 'noodles'},
    {'iconPath': 'assets/categories/rice.svg', 'label': 'riceCake'},
  ];
  //  todo
  final List<Food> foods = [
    Food(
      title: 'Double Cheese\nBurger',
      priceText: 'Rp\n68.321',
      imageAsset: 'assets/food/burger.png',
      heroTag: 'food-1',
    ),
    Food(
      title: 'Fresh\nSalad Bowl',
      priceText: 'Rp\n45.000',
      imageAsset: 'assets/food/salad.png',
      heroTag: 'food-2',
    ),
    Food(
      title: 'Spicy\nNoodles',
      priceText: 'Rp\n32.000',
      imageAsset: 'assets/food/noodles.png',
      heroTag: 'food-3',
    ),
    Food(
      title: 'Cold\nDrinks',
      priceText: 'Rp\n15.500',
      imageAsset: 'assets/food/drinks.png',
      heroTag: 'food-4',
    ),

    Food(
      title: 'Rice Teckpoki',
      priceText: 'Rp\n15.500',
      imageAsset: 'assets/food/rice1.png',
      heroTag: 'food-4',
    ),

    Food(
      title: 'Mochi',
      priceText: 'Rp\n15.500',
      imageAsset: 'assets/food/mochi.png',
      heroTag: 'food-5',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Stack(
            children: [
              SizedBox(width: double.infinity, height: 350.h),
              Container(
                width: double.infinity,
                height: 300.h,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20.r),
                    bottomRight: Radius.circular(20.r),
                  ),
                ),
              ),
              Positioned(
                top: 50.h,
                left: 20.w,
                right: 20.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppBarIcons(
                      icon: Icons.menu,
                      size: 30.sp,
                      iconColor: AppColors.bgColor,
                    ),
                    AppBarIcons(
                      icon: Icons.shopping_cart_checkout,
                      size: 30.sp,
                      iconColor: AppColors.bgColor,
                    ),
                  ],
                ),
              ),
              UserInfo(),
              AppBarStaticsItems(),
              WhatDoEatTextField(),
            ],
          ),

          // todo
          SizedBox(height: 12.h),

          CategoriesListView(height: 120.h, categories: categories),
          // todo
          SizedBox(height: 12.h),
          SizedBox(
            height: 400.h,
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,

              itemCount: foods.length,
              itemBuilder: (BuildContext context, int index) {
                final food = foods[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: FoodCardPopOut(
                    title: food.title,
                    priceText: food.priceText,
                    imageAsset: food.imageAsset,
                    heroTag: food.heroTag,
                    onOpenDetails: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => Scaffold(
                            appBar: AppBar(),
                            body: Center(
                              child: Hero(
                                tag: food.heroTag!,
                                child: Image.asset(
                                  food.imageAsset,
                                  height: 280,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    onAdd: () {
                      print("Added to cart!");
                    },
                  ),
                );
              },
            ),
          ),
          // SizedBox(height: 12.h),
        ],
      ),
    );
  }
}

class FoodCardPopOut extends StatefulWidget {
  const FoodCardPopOut({
    super.key,
    required this.title,
    required this.priceText,
    required this.imageAsset,
    this.heroTag,
    this.onAdd,
    this.onOpenDetails,
  });

  final String title;
  final String priceText;
  final String imageAsset;
  final Object? heroTag;
  final VoidCallback? onAdd;
  final VoidCallback? onOpenDetails;

  @override
  State<FoodCardPopOut> createState() => _FoodCardPopOutState();
}

class _FoodCardPopOutState extends State<FoodCardPopOut> {
  double _scale = 1.0;

  void _down(_) => setState(() => _scale = 0.94);
  void _cancel() => setState(() => _scale = 1.0);
  void _up(_) {
    setState(() => _scale = 1.0);
    widget.onOpenDetails?.call();
  }

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF6BA257);
    const shadow = Color(0xFF616173);

    return SizedBox(
      width: 230,
      height: 330,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Card background
          Container(
            width: 230,
            height: 300,
            decoration: ShapeDecoration(
              color: green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              shadows: const [
                BoxShadow(color: shadow, blurRadius: 14, offset: Offset(6, 8)),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 2),
                  Text(
                    widget.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      height: 1.15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Rp',
                            style: TextStyle(
                              color: Colors.white70,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            widget.priceText,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Material(
                        color: const Color(0xFFE7F0E0),
                        borderRadius: BorderRadius.circular(14),
                        elevation: 8,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: widget.onAdd,
                          child: const SizedBox(
                            height: 46,
                            width: 46,
                            child: Icon(Icons.add, color: Colors.black87),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Pop-out image
          Positioned(
            left: -100,
            right: -8,
            top: 80,
            child: GestureDetector(
              onTapDown: _down,
              onTapCancel: _cancel,
              onTapUp: _up,
              child: AnimatedScale(
                scale: _scale,
                duration: const Duration(milliseconds: 140),
                curve: Curves.easeOutBack,
                child: widget.heroTag == null
                    ? Image.asset(
                        widget.imageAsset,
                        height: 170,
                        fit: BoxFit.contain,
                      )
                    : Hero(
                        tag: widget.heroTag!,
                        child: Image.asset(
                          widget.imageAsset,
                          height: 170,
                          fit: BoxFit.contain,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
