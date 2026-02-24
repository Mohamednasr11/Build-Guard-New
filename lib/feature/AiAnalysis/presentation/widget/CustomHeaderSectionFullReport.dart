import 'package:build_guard/core/constant/color_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomHeaderSectionFullReport extends StatelessWidget {
  const CustomHeaderSectionFullReport({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    // الحصول على حجم الـ padding العلوي (الساعة والبطارية) لضمان عدم تداخل المحتوى معها
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      //padding: EdgeInsets.top(statusBarHeight), // إزاحة المحتوى تحت الـ Status Bar
      height: statusBarHeight + 60, // ارتفاع الـ AppBar التقليدي تقريباً 56-60
      width: double.infinity,
      color: AppColors.primaryColor, // نفس اللون الكحلي
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
        child: Row(
          children: [
            // زر الرجوع
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: SvgPicture.asset("assets/icon/arrow2.svg"),
            ),
            SizedBox(width: 6.5),
            // العنوان
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const Spacer(), // دفع الأيقونات لليمين
            // أيقونة التحميل
            IconButton(
              icon: const Icon(
                Icons.file_download_outlined,
                color: Colors.white,
              ),
              onPressed: () {},
            ),

            // أيقونة المشاركة
            IconButton(
              icon: SvgPicture.asset("assets/icon/share.svg"),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
