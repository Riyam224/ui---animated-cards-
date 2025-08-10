// import 'package:flutter/material.dart';

// class BumpyBottomNav extends StatelessWidget {
//   const BumpyBottomNav({
//     super.key,
//     this.onTapLeft1,
//     this.onTapLeft2,
//     this.onTapRight1,
//     this.onTapRight2,
//     this.onTapCenter,
//   });

//   final VoidCallback? onTapLeft1;
//   final VoidCallback? onTapLeft2;
//   final VoidCallback? onTapRight1;
//   final VoidCallback? onTapRight2;
//   final VoidCallback? onTapCenter;

//   @override
//   Widget build(BuildContext context) {
//     const green = Color(0xFF6BA257);
//     const bg = Color(0xFFEFF3E9); // page background behind the bar

//     return SizedBox(
//       height: 98, // total height incl. bump
//       child: Stack(
//         alignment: Alignment.bottomCenter,
//         children: [
//           // The rounded green bar
//           Positioned(
//             bottom: 0,
//             left: 12,
//             right: 12,
//             child: Container(
//               height: 66,
//               decoration: BoxDecoration(
//                 color: green,
//                 borderRadius: BorderRadius.circular(24),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.15),
//                     blurRadius: 12,
//                     offset: const Offset(0, 6),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   _NavIcon(icon: Icons.bookmark_rounded, onTap: onTapLeft1),
//                   _NavIcon(icon: Icons.edit_note_rounded, onTap: onTapLeft2),

//                   const SizedBox(width: 72), // space kept for the center bump

//                   _NavIcon(
//                     icon: Icons.notifications_rounded,
//                     onTap: onTapRight1,
//                   ),
//                   _NavIcon(icon: Icons.person_rounded, onTap: onTapRight2),
//                 ],
//               ),
//             ),
//           ),

//           // Center bump (white circle with green home icon)
//           Positioned(
//             bottom: 36, // how much it "pops out" above the bar
//             child: GestureDetector(
//               onTap: onTapCenter,
//               child: Material(
//                 color: Colors.white,
//                 elevation: 8,
//                 shape: const CircleBorder(),
//                 child: Container(
//                   width: 64,
//                   height: 64,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: bg, width: 4), // soft rim
//                   ),
//                   child: const Center(
//                     child: Icon(Icons.home_rounded, color: green, size: 30),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _NavIcon extends StatelessWidget {
//   const _NavIcon({required this.icon, this.onTap});
//   final IconData icon;
//   final VoidCallback? onTap;

//   @override
//   Widget build(BuildContext context) {
//     return InkResponse(
//       onTap: onTap,
//       radius: 28,
//       highlightShape: BoxShape.circle,
//       child: const Padding(
//         padding: EdgeInsets.all(10),
//         child: Icon(Icons.circle, size: 0), // placeholder (ignored)
//       ),
//       // Replace the child with your actual icon colored for the bar:
//       // I keep it separate for clarity:
//     );
//   }
// }


import 'package:flutter/material.dart';

/// Bumpy bottom nav with popped center "Home" button.
/// Items order: [bookmark, note, home(center), bell, person]
class BumpyBottomNav extends StatefulWidget {
  const BumpyBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  State<BumpyBottomNav> createState() => _BumpyBottomNavState();
}

class _BumpyBottomNavState extends State<BumpyBottomNav>
    with SingleTickerProviderStateMixin {
  static const green = Color(0xFF6BA257);
  static const bg = Color(0xFFEFF3E9);

  late final AnimationController _pop;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _pop = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 160),
      lowerBound: 0.0,
      upperBound: 0.08, // subtle bounce
    );
    _scale = Tween<double>(begin: 1.0, end: 1.12)
        .chain(CurveTween(curve: Curves.easeOutBack))
        .animate(_pop);
  }

  @override
  void dispose() {
    _pop.dispose();
    super.dispose();
  }

  void _handleTap(int i) {
    // bounce the center button if tapped
    if (i == 2) {
      _pop
        ..forward(from: 0)
        ..reverse();
    }
    widget.onTap(i);
  }

  @override
  Widget build(BuildContext context) {
    const barHeight = 66.0;
    const bumpSize = 64.0;

    return SizedBox(
      height: 98, // total height incl. the bump
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Rounded green bar
          Positioned(
            bottom: 0,
            left: 12,
            right: 12,
            child: Container(
              height: barHeight,
              decoration: BoxDecoration(
                color: green,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  _barIcon(
                    index: 0,
                    icon: Icons.bookmark_rounded,
                    selected: widget.selectedIndex == 0,
                    onTap: _handleTap,
                  ),
                  _barIcon(
                    index: 1,
                    icon: Icons.edit_note_rounded,
                    selected: widget.selectedIndex == 1,
                    onTap: _handleTap,
                  ),

                  const Spacer(), // reserve space under the bump

                  _barIcon(
                    index: 3,
                    icon: Icons.notifications_rounded,
                    selected: widget.selectedIndex == 3,
                    onTap: _handleTap,
                  ),
                  _barIcon(
                    index: 4,
                    icon: Icons.person_rounded,
                    selected: widget.selectedIndex == 4,
                    onTap: _handleTap,
                  ),
                ],
              ),
            ),
          ),

          // Center bump (Home)
          Positioned(
            bottom: barHeight - bumpSize / 2, // pop it above the bar
            child: GestureDetector(
              onTap: () => _handleTap(2),
              child: AnimatedBuilder(
                animation: _scale,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _scale.value,
                    child: Material(
                      color: Colors.white,
                      elevation: 8,
                      shape: const CircleBorder(),
                      child: Container(
                        width: bumpSize,
                        height: bumpSize,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: bg, width: 4), // soft rim
                        ),
                        child: Icon(
                          Icons.home_rounded,
                          color: green,
                          size: 30,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _barIcon({
    required int index,
    required IconData icon,
    required bool selected,
    required ValueChanged<int> onTap,
  }) {
    final color = Colors.white.withOpacity(selected ? 1.0 : 0.75);
    return Expanded(
      child: InkResponse(
        onTap: () => onTap(index),
        radius: 28,
        highlightShape: BoxShape.circle,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Icon(icon, color: color, size: 28),
        ),
      ),
    );
  }
}