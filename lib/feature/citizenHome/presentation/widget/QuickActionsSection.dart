import 'package:build_guard/feature/citizenHome/presentation/widget/QuickActionButton.dart';
import 'package:flutter/material.dart';

class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,

          childAspectRatio: 1.7,
          children: const [
            QuickActionButton(
              title: 'Emergency',
              imagePath: 'assets/images/emergency.png',
            ),
            QuickActionButton(
              title: 'Maintenance Tips',
              imagePath: 'assets/images/maintenance.png',
            ),
            QuickActionButton(
              title: 'Nearby Hazards',
              imagePath: 'assets/images/Nearby.png',
            ),
            QuickActionButton(
              title: 'Reports Library',
              imagePath: 'assets/images/report.png',
            ),
          ],
        ),
      ],
    );
  }
}
