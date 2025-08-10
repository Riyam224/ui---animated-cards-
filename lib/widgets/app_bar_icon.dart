import 'package:flutter/material.dart';

class AppBarIcons extends StatelessWidget {
  const AppBarIcons({
    super.key,
    required this.icon,
    required this.size,
    required this.iconColor,
  });
  final IconData icon;
  final double size;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 45,
      height: 45,

      child: Icon(icon, color: iconColor, size: size),
    );
  }
}
