// import 'package:build_guard/core/constant/color_const.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';

// class CheckNow extends StatelessWidget {
//   const CheckNow({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: () {},
//       style: ElevatedButton.styleFrom(
//         backgroundColor:  AppColor.primaryColor, // لون الكحلي الغامق
//         padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//       ),
//       child: Text(
//         'Check Now',
//         style: TextStyle(color: Colors.white, fontSize: 16),
//       ),
//     );
//   }
// }

import 'package:build_guard/core/constant/color_const.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class CheckNow extends StatelessWidget {
  const CheckNow({super.key});

  Future<void> _captureBuildingImage(BuildContext context) async {
    final ImagePicker picker = ImagePicker();
    try {
      final XFile? photo = await picker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: CameraDevice.rear,
      );

      if (photo != null) {
        File imageFile = File(photo.path);
        debugPrint("Image Captured: ${imageFile.path}");
      }
    } catch (e) {
      debugPrint("Error capturing image: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    // حساب معامل التوسع بناءً على عرض الشاشة لضمان الاستجابة (Responsive)
    // نعتبر العرض القياسي للتصميم هو 375
    double scaleFactor = MediaQuery.of(context).size.width / 375;

    // تحديد الأبعاد المطلوبة مع معامل التوسع (بحد أقصى للحفاظ على الشكل)
    double targetWidth = 94 * scaleFactor;
    double targetHeight = 33 * scaleFactor;

    return InkWell(
      onTap: () => _captureBuildingImage(context),
      borderRadius: BorderRadius.circular(
        8,
      ), // لضمان ظهور تأثير الضغط بشكل دائري
      child: Container(
        width: targetWidth.clamp(
          80.0,
          110.0,
        ), // قيود لضمان عدم صغر أو كبر الحجم بشكل مفرط
        height: targetHeight.clamp(30.0, 40.0),
        decoration: BoxDecoration(
          color: AppColor.primaryColor,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: AppColor.primaryColor.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Center(
          child: FittedBox(
            // لضمان احتواء النص داخل الحجم الصغير دون خروج عنه
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                'Check Now',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12, // تقليل الحجم ليتناسب مع أبعاد الحاوية
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
