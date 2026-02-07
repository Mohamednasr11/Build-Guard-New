import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomActionButton.dart';
import 'package:flutter/material.dart';

class Buildactionsection extends StatelessWidget {
  const Buildactionsection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomActionButton(
          text: "DIY Repair Steps",
          bgColor: const Color(0xFF003354),
          textColor: Colors.white,
          onPressed: () {},
        ),
        const SizedBox(height: 12),
        CustomActionButton(
          text: "View Full Report & Solutions",
          bgColor: Colors.white,
          textColor: const Color(0xFF003354),
          onPressed: () {},
        ),
        const SizedBox(height: 30), // مسافة أمان في نهاية الصفحة
      ],
    );
  }
}
