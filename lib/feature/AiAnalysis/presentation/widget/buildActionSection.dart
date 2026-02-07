import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/routes/route.dart';

import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomActionButton.dart';
import 'package:flutter/material.dart';

class Buildactionsection extends StatefulWidget {
  // إضافة دوال اختيارية لاستخدامها في الـ Navigation مستقبلاً
  final VoidCallback? onDIYPressed;
  final VoidCallback? onReportPressed;

  const Buildactionsection({
    super.key,
    this.onDIYPressed,
    this.onReportPressed,
  });

  @override
  State<Buildactionsection> createState() => _BuildactionsectionState();
}

class _BuildactionsectionState extends State<Buildactionsection> {
  // 0 يعني الزر الأول مختار، 1 يعني الزر الثاني مختار
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // الزر الأول
        CustomActionButton(
          text: "DIY Repair Steps",
          // تبديل الألوان ديناميكياً بناءً على selectedIndex
          bgColor: selectedIndex == 0 ? AppColor.primaryColor : Colors.white,
          textColor: selectedIndex == 0 ? Colors.white : AppColor.primaryColor,
          onPressed: () {
            setState(() => selectedIndex = 0);
            if (widget.onDIYPressed != null) widget.onDIYPressed!();
          },
        ),

        const SizedBox(height: 12),

        // الزر الثاني
        CustomActionButton(
          text: "View Full Report & Solutions",
          bgColor: selectedIndex == 1 ? AppColor.primaryColor : Colors.white,
          textColor: selectedIndex == 1 ? Colors.white : AppColor.primaryColor,
          onPressed: () {
            setState(() => selectedIndex = 1);
            if (widget.onReportPressed != null) widget.onReportPressed!();
            Navigator.pushNamed(context, AppRoute.viewfullreportSolution);
          },
        ),

        const SizedBox(height: 30),
      ],
    );
  }
}
