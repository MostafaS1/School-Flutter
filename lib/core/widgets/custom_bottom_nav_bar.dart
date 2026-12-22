import 'package:flutter/material.dart';
import 'package:flutter_school_app/core/widgets/space_widget.dart';
import 'package:get/get.dart';

import '../../../../core/utlis/size_config.dart';
import '../../../../core/routes/app_routes.dart';

const Color primaryColor = Color(0xFF49336F);

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
  });

  final int selectedIndex;

  void navigateToPage(int index) {
    if (index == selectedIndex) return;

    switch (index) {
      case 0:
        Get.offNamed(AppRoutes.home);
        break;

      case 1:
        Get.offNamed(AppRoutes.history);
        break;

      case 2:
        Get.offNamed(AppRoutes.scanner);
        break;

      case 3:
        Get.offNamed(AppRoutes.allergies);
        break;

      case 4:
        Get.offNamed(AppRoutes.profile);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = SizeConfig.defaultSize!;

    final barHeight = d * 10.2; // white bar height
    final circleSize = d * 7.3; // scanner circle diameter

    return SizedBox(
      // bar + half of the circle only, so there is no extra space above
      height: barHeight + circleSize / 2,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: barHeight,
              padding: const EdgeInsets.only(bottom: 25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(d * 1.2),
                  bottomRight: Radius.circular(d * 1.2),
                ),
                border: Border(
                  top: BorderSide(
                    color: const Color(0xFFE5E5E5),
                    width: d * 0.1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  navItem(Icons.home_outlined, 'Home', 0, d),
                  navItem(Icons.access_time, 'History', 1, d),

                  // empty slot under the circle
                  const Expanded(
                    child: SizedBox(),
                  ),

                  navItem(
                    Icons.verified_user_outlined,
                    'Allergies',
                    3,
                    d,
                  ),

                  navItem(
                    Icons.person_outline,
                    'Profile',
                    4,
                    d,
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            top: 0,
            child: GestureDetector(
              onTap: () => navigateToPage(2),
              child: Container(
                width: circleSize,
                height: circleSize,
                decoration: BoxDecoration(
                  color: primaryColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.18),
                      blurRadius: d * 1,
                      spreadRadius: d * 0.6,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.document_scanner_outlined,
                  color: Colors.white,
                  size: d * 2.8,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget navItem(
      IconData icon,
      String title,
      int index,
      double d,
      ) {
    final bool isSelected = selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => navigateToPage(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: d * 2.6,
              color: isSelected ? primaryColor : const Color(0xFF686574),
            ),
            SizedBox(height: d * 0.5),
            Text(
              title,
              style: TextStyle(
                fontSize: d * 1.3,
                fontWeight: FontWeight.w600,
                color: isSelected ? primaryColor : const Color(0xFF686574),
              ),
            ),
          ],
        ),
      ),
    );
  }
}