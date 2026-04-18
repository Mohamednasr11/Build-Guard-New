import 'package:build_guard/core/routes/route.dart';
import 'package:flutter/material.dart';

class AreaRequestCard extends StatelessWidget {
  const AreaRequestCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // العرض والارتفاع حسب التصميم، غالباً بياخد العرض المتاح
      width: double.infinity,
      padding: const EdgeInsets.all(24.0), // Padding داخلي مريح
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), // حواف دائرية ناعمة
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5), // ظل خفيف من الأسفل
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // أيقونة اللوكيشن داخل دائرة خلفيتها زرقاء فاتحة
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE1EBF1), // لون الخلفية الفاتح للأيقونة
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.location_on,
              color: Color(0xFF003D5B), // نفس اللون الكحلي في التصميم
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          // العنوان الرئيسي
          const Text(
            '3 New Requests',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900, // Bold تقيل زي الصورة
              color: Color(0xFF003D5B),
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          // النص الفرعي
          const Text(
            'Found in your area',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey, // لون رمادي هادي
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 20),
          // زر View All
          SizedBox(
            width: 110, // عرض محدد للزر زي التصميم
            height: 44,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoute.MyRequestsScreen);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF003D5B), // اللون الكحلي الغامق
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'View All',
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
