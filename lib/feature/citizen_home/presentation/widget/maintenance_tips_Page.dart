import 'package:build_guard/feature/citizen_home/data/MaintenanceTipModel.dart';
import 'package:build_guard/feature/citizen_home/presentation/widget/custom_devider.dart';
import 'package:build_guard/feature/citizen_home/presentation/widget/custom_Iteam_continar.dart';

import 'package:flutter/material.dart';

class MaintenanceTipsPage extends StatelessWidget {
  const MaintenanceTipsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MaintenanceTip> tips = [
      MaintenanceTip(
        title: "Check for Floor Settlement",
        description: "Notice sloping floors or gaps at wall bases.",
        iconPath: "assets/images/dawin.png",
      ),
      MaintenanceTip(
        title: "Inspect Door/Window Frames",
        description: "Ensure no gaps and smooth operation.",
        iconPath: "assets/images/Door.png",
      ),
      MaintenanceTip(
        title: "Ventilate Properly",
        description: "Prevent moisture buildup and mold.",
        iconPath: "assets/images/Ventilat.png",
      ),
      MaintenanceTip(
        title: "Regular Plumbing Check",
        description: "Fix hidden or visible leaks immediately.",
        iconPath: "assets/images/Plumbing.png",
      ),
      MaintenanceTip(
        title: "Consult an Engineer",
        description: "If in doubt, seek professional advice.",
        iconPath: "assets/images/Engeneer.png",
      ),
      MaintenanceTip(
        title: "Balcony Maintenance",
        description: "Check railings and floors for rust or cracks.",
        iconPath: "assets/images/Balcony.png",
      ),
    ];

    return Container(
      width: 343,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),

        border: Border.all(color: Colors.black.withOpacity(0.2), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: tips.length,
        separatorBuilder: (context, index) => const CustomDevider(),
        itemBuilder: (context, index) {
          return CustomIteamContinar(
            title: tips[index].title,
            description: tips[index].description,
            iconPath: tips[index].iconPath,
          );
        },
      ),
    );
  }
}
