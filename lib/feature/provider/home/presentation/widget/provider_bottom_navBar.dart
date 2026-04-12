import 'package:build_guard/feature/citizen_home/presentation/widget/build_nav_Item.dart';
import 'package:flutter/material.dart';

class ProviderBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onItemSelected;

  const ProviderBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    const Color activeColor = Color(0xFFF57C00);
    const Color inactiveColor = Color(0xFF013958);

    return BottomAppBar(
      elevation: 20,
      color: Colors.transparent,
      shape: const CircularNotchedRectangle(),
      notchMargin: 5.0,
      clipBehavior: Clip.antiAlias,
      child: Container(
        height: 61,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE0E0E0), width: 1.2),
        ),
        child: Row(
          children: [
            // الجزء الأيمن
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  BuildNavItem(
                    onTap: () => onItemSelected(0),
                    svgPath: 'assets/icon/request.svg',
                    label: "Requests",
                    color: currentIndex == 0 ? activeColor : inactiveColor,
                    isActive: currentIndex == 0,
                  ),
                  BuildNavItem(
                    onTap: () => onItemSelected(1),
                    svgPath: 'assets/icon/schedule.svg',
                    label: "Schedule",
                    color: currentIndex == 1 ? activeColor : inactiveColor,
                    isActive: currentIndex == 1,
                  ),
                ],
              ),
            ),

            // الفراغ المخصص للـ FAB (Index 2)
            const SizedBox(width: 45),

            // الجزء الأيسر
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  BuildNavItem(
                    onTap: () => onItemSelected(3), // لاحظ هنا 3 مش 2
                    svgPath: 'assets/icon/project.svg',
                    label: "Projects",
                    color: currentIndex == 3 ? activeColor : inactiveColor,
                    isActive: currentIndex == 3,
                  ),
                  BuildNavItem(
                    onTap: () => onItemSelected(4), // لاحظ هنا 4 مش 3
                    svgPath: 'assets/icon/profile.svg',
                    label: "Profile",
                    color: currentIndex == 4 ? activeColor : inactiveColor,
                    isActive: currentIndex == 4,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
