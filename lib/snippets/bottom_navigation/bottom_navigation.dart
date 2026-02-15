import 'package:flutter/material.dart';
import 'package:flutter_snippets/snippets/bottom_navigation/bottom_nav_data.dart';
import 'package:flutter_snippets/snippets/bottom_navigation/bottom_nav_item.dart';

const bottomNavBgColor = Color(0xFF17203A);

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int selectedNavIndex = 0;
  List<String> pages = ["Home", "Wallet", "Market Place", "Profile"];

  void onSelect(int index) {
    setState(() {
      selectedNavIndex = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(pages[selectedNavIndex]),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: EdgeInsets.all(12),
          margin: EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            color: bottomNavBgColor.withValues(alpha: 0.8),
            borderRadius: BorderRadius.all(Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: bottomNavBgColor.withValues(alpha: 0.3),
                offset: Offset(0, 20),
                blurRadius: 20
              )
            ]
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: 
              List.generate(bottomNavItems.length, (index) => BottomNavItem(
                navIcon: bottomNavItems[index].icon,
                onTap: () => onSelect(index),
                isActive: selectedNavIndex == index,
              )
            )
            ,
          ),
        ),
      ),
    );
  }
}