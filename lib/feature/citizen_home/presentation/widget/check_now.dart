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
    double scaleFactor = MediaQuery.of(context).size.width / 375;

    double targetWidth = 94 * scaleFactor;
    double targetHeight = 33 * scaleFactor;

    return InkWell(
      onTap: () => _captureBuildingImage(context),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: targetWidth.clamp(80.0, 110.0),
        height: targetHeight.clamp(30.0, 40.0),
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryColor.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                'Check Now',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12, // تقليل الحجم ليتناسب مع أبعاد الحاوي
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
