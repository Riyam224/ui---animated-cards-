import 'package:flutter/material.dart';
import 'package:meal_anim/widgets/bottom_nav_bar.dart';
import 'package:meal_anim/widgets/home_view_body.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _index = 2;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BumpyBottomNav(
        selectedIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
      body: HomeViewBody(),
    );
  }
}
