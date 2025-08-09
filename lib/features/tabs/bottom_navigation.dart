import 'package:flutter/material.dart';

// App Theme
import 'package:betban/core/themes/constants/app_colors.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _selectedIndex = 0;

  static const _icons = [
    Icons.close,
    Icons.refresh,
    Icons.chat_bubble,
    Icons.person,
  ];

  void _onTap(int idx) => setState(() => _selectedIndex = idx);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),                // ← transparent background
            border: Border.all(color: Colors.white),  // ← white border
            borderRadius: BorderRadius.circular(15),  // ← pill shape
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(_icons.length, (i) {
              final selected = i == _selectedIndex;
              return GestureDetector(
                onTap: () => _onTap(i),
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.greenColorScheme.primary        // selected circle
                        : Colors.white,          // unselected square
                    shape:
                        selected ? BoxShape.circle : BoxShape.rectangle,
                    borderRadius: selected
                        ? null
                        : BorderRadius.circular(12),
                  ),
                  child: Icon(_icons[i], color: Colors.black),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
