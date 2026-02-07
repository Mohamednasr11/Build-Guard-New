import 'package:build_guard/core/routes/route.dart';
import 'package:flutter/material.dart';

class ProgressImageProcessing extends StatefulWidget {
  const ProgressImageProcessing({super.key,required this.capturedImagePath,  });
  final String? capturedImagePath;
  @override
  State<ProgressImageProcessing> createState() =>
      _ProgressImageProcessingState();
}

class _ProgressImageProcessingState extends State<ProgressImageProcessing>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    // 1. إعداد أنميشن الدوران
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3), // سرعة الدوران
    )..repeat(); // يلف بشكل مستمر

    // 2. محاكاة انتظار الموديل ثم الانتقال لصفحة النتيجة
    _navigateToResult();
  }

void _navigateToResult() async {
    await Future.delayed(const Duration(seconds: 4));

    if (mounted) {
      // نمرر مسار الصورة الذي استلمناه من الكاميرا إلى الصفحة التالية
      Navigator.pushNamed(
        context,
        AppRoute.analysisResultImage,
        arguments: widget.capturedImagePath, // التعديل هنا
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose(); // تنظيف الذاكرة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // AppColor.backgroundColor
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // أنميشن الدوران حول الصورة
            RotationTransition(
              turns: _controller,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.blue.withOpacity(0.2), // إطار خفيف بيلف
                    width: 2,
                  ),
                ),
                child: Image.asset(
                  "assets/images/image_analysis.png",
                  width: 225,
                  height: 224,
                ),
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              "Analyzing Image....",
              style: TextStyle(
                color: Colors.black,
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),
            // مؤشر تحميل دائري صغير للتأكيد
            const CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
          ],
        ),
      ),
    );
  }
  
}
