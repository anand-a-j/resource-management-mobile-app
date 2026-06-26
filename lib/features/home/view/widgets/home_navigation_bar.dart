import 'package:ewire_store/core/extension/common.dart';
import 'package:flutter/material.dart';

class HomeNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int index) onDestinationChange;

  const HomeNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 98,
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(width: 0.5, color: context.secondaryContainer),
        ),
      ),
      child: BottomNavigationBar(
        elevation: 0.0,
        currentIndex: selectedIndex,
        onTap: onDestinationChange,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: context.primary,
        unselectedItemColor: context.secondaryContainer,
        selectedLabelStyle: context.labelLarge?.copyWith(
          fontWeight: FontWeight.w500,
          color: context.primary,
          height: 2.5,
        ),
        unselectedLabelStyle: context.labelLarge?.copyWith(
          fontWeight: FontWeight.w400,
          color: context.secondaryContainer,
          height: 2.5,
        ),
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.list,
              size: 25,
              color: selectedIndex == 0
                  ? context.primary
                  : context.secondaryContainer,
            ),
            label: "Project",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.list,
              size: 25,
              color: selectedIndex == 1
                  ? context.primary
                  : context.secondaryContainer,
            ),
            label: "Resources",
          ),
        ],
      ),
    );
  }
}
