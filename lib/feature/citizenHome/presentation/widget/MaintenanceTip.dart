import 'package:build_guard/core/constant/color_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MaintenanceTip extends StatelessWidget {
  const MaintenanceTip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16,  ),
      width: 311,
      height: 32,

      decoration: BoxDecoration(
        color: AppColor.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0x01395833), width: 5),
      ),
      child: Row(
        children: [
          Icon(Icons.lightbulb_outline, color: AppColor.primaryColor, size: 20),
          const SizedBox(width: 16),
          const Expanded(
            child: Text(
              'Heat expands cracks. Check your roof.',
              style: TextStyle(
                fontSize: 14,
                fontFamily: 'Poppins',
                color: AppColor.primaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
