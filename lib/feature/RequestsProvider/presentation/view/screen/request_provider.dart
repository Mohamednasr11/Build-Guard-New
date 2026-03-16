import 'package:build_guard/core/constant/color_const.dart';
import 'package:flutter/material.dart';
// يجب استيراد خدمات النظام لضبط لون شريط الحالة
import 'package:flutter/services.dart';

class MyRequestsScreen extends StatelessWidget {
  const MyRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. حل مشكلة الـ StatusBar (الوقت والشبكة):
    // نستخدم SystemUiOverlayStyle لفرض اللون الأبيض على نصوص شريط الحالة
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // جعل خلفية شريط الحالة شفافة
        statusBarIconBrightness: Brightness
            .light, // جعل الأيقونات والنصوص بيضاء (لأن خلفية الـ Header داكنة)
        statusBarBrightness: Brightness.dark, // ضروري لنظام iOS (لتطبيق Light)
      ),
      child: Scaffold(
        // نقوم ببناء الـ Body مباشرة لتجنب تداخلات AppBar الافتراضي
        body: SafeArea(
          top: false, // لا تترك مسافة علوية، نريد الـ Header أن يصل للقمة
          child: Column(
            children: [
              // 2. حل مشكلة اللون الأسود وجعل الـ Header ريسبونسيف:
              const CustomAppBar(),

              // 3. الجزء الخاص بأزرار التبديل Tabs
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 20.0,
                  horizontal: 16.0,
                ),
                child: Row(
                  children: [
                    Expanded(child: TabButton(title: "Active", isActive: true)),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TabButton(title: "History", isActive: false),
                    ),
                  ],
                ),
              ),

              // 4. القائمة (ListView)
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  children: [
                    buildRequestCard(
                      status: "Completed",
                      statusColor: Colors.blue[50]!,
                      textColor: Colors.blue[900]!,
                    ),
                    const SizedBox(height: 16),
                    buildRequestCard(
                      status: "Cancelled",
                      statusColor: Colors.red[50]!,
                      textColor: Colors.red[800]!,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -------------------------------------------------------------------
// 5. الـ CustomAppBar الـ "Responsive" والمضمون لونه
// -------------------------------------------------------------------
class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    // نستخدم Container بسيط كـ AppBar، مما يمنحنا تحكماً كاملاً باللون والارتفاع
    return Container(
      // الارتفاع ثابت تقريباً لكن يمكن ضبطه، الأهم هو كيف يتصرف الـ SafeArea
      height: 120, // ارتفاع إجمالي مناسب
      width: double.infinity, // يشغل عرض الشاشة بالكامل
      decoration: const BoxDecoration(
        color:
            AppColors.primaryColor, // هنا تم ضمان اللون الأزرق الداكن المطلوووب
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(8), // حواف دائرية مثل التصميم
          bottomRight: Radius.circular(8),
        ),
      ),
      // نستخدم SafeArea هنا لضمان أن النص يظهر أسفل الـ StatusBar (نص الساعة والشبكة)
      child: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center, // توسيط النص أفقياً
            children: [
              Text(
                'My Requests',
                style: TextStyle(
                  color:
                      Colors.white, // لون النص أبيض ليتباين مع الخلفية الداكنة
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- باقي الودجتس (كروت الطلبات والأزرار) للحفاظ على التصميم ---
// ... (أكواد TabButton و buildRequestCard ستبقى كما هي تقريباً في الكود السابق لتطابق التصميم) ...

class TabButton extends StatelessWidget {
  final String title;
  final bool isActive;
  const TabButton({super.key, required this.title, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primaryColor : Colors.white,
        borderRadius: BorderRadius.circular(
          25,
        ), // يجعل الزر بيضاوي الشكل تماماً
        border: Border.all(color: Colors.white, width: 1), // إطار خفيف للأبيض
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : AppColors.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

Widget buildRequestCard({
  required String status,
  required Color statusColor,
  required Color textColor,
}) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(
                    'https://via.placeholder.com/150',
                  ), // استبدلها بالصورة الصحيحة
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Helal ghanem",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors
                          .primaryColor, // لون النص الرئيسي داخل الكارد (يمكن تعديله حسب التصميم)
                    ),
                  ),
                  const Text(
                    "Structural Integrity",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                status,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const DetailRow(
          icon: Icons.calendar_today_outlined,
          text: "29/01/2026",
          otherText: "10:00 AM",
        ),
        const SizedBox(height: 8),
        const DetailRow(
          icon: Icons.location_on_outlined,
          text: "25 El-Galaa st, Mansoura.",
        ),
        const Divider(height: 25),
        const Row(
          children: [
            Icon(
              Icons.description_outlined,
              size: 20,
              color: AppColors.primaryColor,
            ),
            SizedBox(width: 8),
            Text(
              "View Attached Report",
              style: TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class DetailRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final String? otherText;
  const DetailRow({
    super.key,
    required this.icon,
    required this.text,
    this.otherText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(color: Colors.grey)),
        if (otherText != null) ...[
          const SizedBox(width: 20),
          const Icon(Icons.access_time, size: 16, color: Colors.grey),
          const SizedBox(width: 8),
          Text(otherText!, style: const TextStyle(color: Colors.grey)),
        ],
      ],
    );
  }
}
