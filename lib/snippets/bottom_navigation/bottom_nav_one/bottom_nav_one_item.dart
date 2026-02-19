import 'package:flutter/material.dart';

class BottomNavOneItem extends StatelessWidget {
  const BottomNavOneItem({super.key, required this.navIcon, required this.isActive, required this.onTap});

  final IconData navIcon;
  final bool isActive;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBar(isActive: isActive),
          SizedBox(
            height: 36,
            width: 36,
            child: Opacity(opacity: isActive ? 1 : 0.5, child: Icon(navIcon, color: Colors.white70,)),
          ),
        ],
      ),
    );
  }
}

class AnimatedBar extends StatelessWidget {
  const AnimatedBar({super.key, required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      margin: EdgeInsets.only(bottom: 2),
      height: 4,
      width: isActive ? 20 : 0,
      decoration: BoxDecoration(
        color: Color(0xFF81B4FF),
        borderRadius: BorderRadius.all(Radius.circular(12))
      ),
    );
  }
}