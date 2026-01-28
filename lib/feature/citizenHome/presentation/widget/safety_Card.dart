import 'package:flutter/material.dart';
import 'package:build_guard/feature/citizenHome/presentation/widget/CheckNow.dart';

class SafetyCard extends StatelessWidget {
  const SafetyCard({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    // عرض متجاوب يضمن عدم الخروج عن حواف الشاشات الصغيرة
    double cardWidth = screenWidth > 375 ? 343 : screenWidth * 0.9;

    return Center(
      child: Stack(
        alignment: Alignment.topCenter,
        clipBehavior: Clip.none,
        children: [
          // 1. البطاقة البيضاء (The Main Card)
          Container(
            margin: const EdgeInsets.only(top: 70),
            width: cardWidth,
            height: 198, // الارتفاع المطلوب
            // تقليل الحشوة العلوية قليلاً (من 75 إلى 65) لتوفير مساحة داخلية
            padding: const EdgeInsets.fromLTRB(20, 65, 20, 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // جزء النصوص
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Your Home is Safe',
                      style: TextStyle(
                        fontSize: 22, // تصغير بسيط جداً للخط لتجنب الـ Overflow
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // دمج النصوص في ويدجت واحد يوفر مساحة رأسية كبيرة
                    const Text(
                      'Last check: 2 days ago. No new\nrisks detected.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                        color: Color(0xFF7C7C7C),
                        height: 1.3,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),

                // زر Check Now
                // استخدام Flexible أو وضعه مباشرة مع التأكد من المساحة
                const CheckNow(),
              ],
            ),
          ),

          // 2. صورة الدرع (The Shield Image)
          Positioned(
            top: 0,
            child: Image.asset(
              'assets/images/saefcart.png',
              height: 145,
              width: 133,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
