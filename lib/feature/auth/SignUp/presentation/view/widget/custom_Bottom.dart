import 'package:build_guard/core/constant/color_const.dart';
import 'package:flutter/material.dart';

class CustomBottom extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const CustomBottom({
    super.key,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // الحصول على أبعاد الشاشة
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Ink(
        decoration: BoxDecoration(
          color: onTap != null ? AppColors.primaryColor : Colors.grey[400],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Container(
          width: double.infinity, // يأخذ العرض المتاح له من الأب
          // جعل الارتفاع متجاوب (مثلاً 7% من ارتفاع الشاشة)
          // مع تحديد حدود دنيا وقصوى لضمان الشكل
          height: (screenHeight * 0.07).clamp(48.0, 64.0),
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
          alignment: Alignment.center,
          child: FittedBox(
            // لضمان صغر حجم النص إذا كان طويلاً جداً على الشاشة
            fit: BoxFit.scaleDown,
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                
                fontSize: screenWidth * 0.05 > 20 ? 20 : screenWidth * 0.05,
                fontWeight: FontWeight.w600,
                fontFamily: "Inter",
              ),
            ),
          ),
        ),
      ),
    );
  }
}
