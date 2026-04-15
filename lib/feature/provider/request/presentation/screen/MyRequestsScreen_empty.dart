import 'package:flutter/material.dart';

// --- MAIN SCREEN WITH LOGIC ---
// هذا الجزء هو الشاشة الرئيسية التي تحتوي على المنطق الأساسي
class MyRequestsScreenEmpty extends StatelessWidget {
  const MyRequestsScreenEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    // --- MOCK DATA ---
    // يمكنك استبدال هذه البيانات بالبيانات القادمة من API أو BLoC
    final List<Map<String, dynamic>> requestsList =
        []; // مصفوفة فارغة لمحاكاة حالة "All Caught Up"
    // final List<Map<String, dynamic>> requestsList = [
    //   {'name': 'Ahmed Ali', 'service': 'Repair Assessment', 'time': '10:00 AM', 'date': '29/01/2026', 'address': '25 El-Galaa st, Mansoura.', 'report_url': 'some_url', 'has_report': true},
    //   {'name': 'Saleh Ahmed', 'service': 'Repair Assessment', 'time': '09:00 AM', 'date': '30/01/2026', 'address': '25 El-Galaa st, Mansoura.', 'report_url': 'some_url', 'has_report': true},
    // ];

    return Scaffold(
      backgroundColor: const Color(
        0xFFF0F2F5,
      ), // لون الخلفية الفاتح في الصورة (تقريباً #F0F2F5)
      body: Column(
        children: [
          // 1. Custom Header (The Dark Blue AppBar with Status Bar)
          _CustomHeader(requestCount: requestsList.length),

          // 2. Content Area
          Expanded(
            child: requestsList.isEmpty
                ? const EmptyStateView() // عرض حالة "لا توجد طلبات" إذا كانت القائمة فارغة
                : const RequestListView(), // عرض حالة "توجد طلبات" (تم تنفيذها في الخطوة السابقة)
          ),
        ],
      ),
    );
  }
}

// --- 1. CUSTOM HEADER WIDGET ---
// جزء الهيدر (الأزرق الغامق) الذي يحتوي على حالة البطارية والوقت وعدد الطلبات
class _CustomHeader extends StatelessWidget {
  final int requestCount;

  const _CustomHeader({required this.requestCount});

  @override
  Widget build(BuildContext context) {
    // الألوان الدقيقة من الصورة
    const Color headerColor = Color(0xFF034468); // كحلي غامق (Dark Teal/Blue)
    const Color countBadgeColor = Color(0xFFE97931); // برتقالي الـ Badge

    return Container(
      padding: const EdgeInsets.only(top: 15, left: 16, right: 16, bottom: 20),
      color: headerColor,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Status Bar Row (MOCKUP for looks, use actual status bar for functionality)
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "8:15",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.signal_cellular_alt,
                      size: 14,
                      color: Colors.white,
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.wifi, size: 14, color: Colors.white),
                    SizedBox(width: 4),
                    Icon(Icons.battery_full, size: 14, color: Colors.white),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),

            // App Title Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "My Requests",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w500, // Semi-bold
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(width: 10),
                // Custom Count Badge
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: const BoxDecoration(
                    color: countBadgeColor,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    "$requestCount",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// --- 2. EMPTY STATE VIEW WIDGET ---
// هذا الجزء يتم عرضه عندما تكون قائمة الطلبات فارغة (تطبيقك للتصميم الجديد بدقة)
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // The circular checkmark icon
          Container(
            width: 120,
            height: 120,
            decoration: const BoxDecoration(
              color: Color(
                0xFFE0E0E0,
              ), // لون رمادي فاتح للخلفية الدائرية (تقريباً #E0E0E0)
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check,
              size: 60,
              color: Color(
                0xFFAEAEAE,
              ), // لون رمادي أغمق لعلامة الصح (تقريباً #AEAEAE)
            ),
          ),
          const SizedBox(height: 40), // مسافة كبيرة كما في الصورة
          // Main Title
          const Text(
            "All Caught Up!",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF1E1E1E), // لون أسود باهت (تقريباً #1E1E1E)
              fontSize: 20,
              fontWeight: FontWeight.w600, // Semi-bold
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 12),

          // Subtitle
          const Text(
            "No pending job requests at the moment.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(
                0xFF888888,
              ), // لون رمادي متوسط للنص الثانوي (تقريباً #888888)
              fontSize: 14,
              height: 1.4, // تباعد سطري أفضل
            ),
          ),
        ],
      ),
    );
  }
}

// --- 3. PLACEHOLDER FOR THE REQUEST LIST VIEW ---
// (تم نقل تفاصيل هذا الجزء من إجابة سابقة للتبسيط، يمكنك استدعاؤه هنا)
class RequestListView extends StatelessWidget {
  const RequestListView({super.key});

  @override
  Widget build(BuildContext context) {
    // يمكنك إضافة الـ Custom Cards التي نفذناها سابقاً هنا
    // مثال:
    // return ListView.builder(
    //   padding: const EdgeInsets.all(16),
    //   itemCount: 2,
    //   itemBuilder: (context, index) {
    //     return const RequestCard(...); // استدعاء الـ Widget المنفصل
    //   },
    // );
    return const Center(
      child: Text("Requests Loaded (Placeholder for Card List)"),
    );
  }
}
