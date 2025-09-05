import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/strings.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const BottomNavBar({super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  ColorFilter _getColorFilter(int index) {
    return selectedIndex == index
        ? ColorFilter.mode(Colors.blue.shade200, BlendMode.srcIn)
        : ColorFilter.mode(AppColor.unselectedButtonColor , BlendMode.srcIn);
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            'assets/icons/icon_home.svg',
            colorFilter: _getColorFilter(0),
          ),
          label: AppStrings.main,
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            'assets/icons/mock_icon_auth/profile.svg',
            colorFilter: _getColorFilter(1),
          ),
          label: AppStrings.profile,
        ),
      ],
      currentIndex: selectedIndex,
      selectedItemColor: Colors.blue.shade200,
      onTap: onItemTapped,
    );
  }
}
