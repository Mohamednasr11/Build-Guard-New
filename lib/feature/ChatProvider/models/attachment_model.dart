import 'dart:math';

import 'package:build_guard/core/constant/images_const.dart';

import 'package:build_guard/feature/ChatProvider/presentation/screens/document_preview.dart';
import 'package:build_guard/feature/ChatProvider/presentation/screens/image_preview_screen.dart';
import 'package:build_guard/feature/ChatProvider/presentation/screens/location_picker_screen.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/attachment_options_widget.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/camera_widget_setup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

class AttachmentModal extends StatefulWidget {
  final Function(String imagePath, String? caption)? onImageSelected;
  final Function(String documentPath, String documentName)? onDocumentSelected;
  final Function(
    double latitude,
    double longitude,
    String url,
    String city,
    String cityAr,
    String area,
    String areaAr,
    String country,
    String region,
    String placeUrl,
    String nameAr,
  )?
  onLocationSelected;

  const AttachmentModal({
    super.key,
    this.onImageSelected,
    this.onDocumentSelected,
    this.onLocationSelected,
  });

  static void show(
    BuildContext context, {
    Function(String imagePath, String? caption)? onImageSelected,
    Function(String documentPath, String documentName)? onDocumentSelected,
    Function(
      double latitude,
      double longitude,
      String url,
      String city,
      String cityAr,
      String area,
      String areaAr,
      String country,
      String region,
      String placeUrl,
      String nameAr,
    )?
    onLocationSelected,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => AttachmentModal(
        onImageSelected: onImageSelected,
        onDocumentSelected: onDocumentSelected,
        onLocationSelected: onLocationSelected,
      ),
    );
  }

  @override
  State<AttachmentModal> createState() => _AttachmentModalState();
}

class _AttachmentModalState extends State<AttachmentModal> {
  final ImagePicker _imagePicker = ImagePicker();

  Future<void> _takePhoto() async {
    try {
      final rootNavigator = Navigator.of(context, rootNavigator: true);
      Navigator.of(context).pop();
      await Future.delayed(const Duration(milliseconds: 300));

      final String? photoPath = await rootNavigator.push<String>(
        MaterialPageRoute(builder: (context) => const CameraWidgetSetUp()),
      );

      if (photoPath != null) {
        final result = await rootNavigator.push<Map<String, dynamic>>(
          MaterialPageRoute(
            builder: (context) => ImagePreviewScreen(imagePath: photoPath),
          ),
        );

        if (result != null && widget.onImageSelected != null) {
          widget.onImageSelected!(
            result['path'] as String,
            result['caption'] as String?,
          );
        }
      }
    } catch (e) {
      debugPrint('Error in _takePhoto: $e');
    }
  }

  Future<void> _pickImageFromGallery() async {
    try {
      final rootNavigator = Navigator.of(context, rootNavigator: true);
      Navigator.of(context).pop();
      await Future.delayed(const Duration(milliseconds: 300));

      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (image != null) {
        final result = await rootNavigator.push<Map<String, dynamic>>(
          MaterialPageRoute(
            builder: (context) => ImagePreviewScreen(imagePath: image.path),
          ),
        );

        if (result != null && widget.onImageSelected != null) {
          widget.onImageSelected!(
            result['path'] as String,
            result['caption'] as String?,
          );
        }
      }
    } catch (e) {
      debugPrint('Error in _pickImageFromGallery: $e');
    }
  }

  Future<void> _pickDocument() async {
    try {
      final rootNavigator = Navigator.of(context, rootNavigator: true);
      Navigator.of(context).pop();
      await Future.delayed(const Duration(milliseconds: 300));

      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'txt', 'xls', 'xlsx'],
        allowMultiple: false,
      );

      if (result != null && result.files.isNotEmpty) {
        final file = result.files.first;

        final previewResult = await rootNavigator.push<Map<String, dynamic>>(
          MaterialPageRoute(
            builder: (context) => DocumentPreviewScreen(
              documentPath: file.path!,
              documentName: file.name,
            ),
          ),
        );

        if (previewResult != null && widget.onDocumentSelected != null) {
          widget.onDocumentSelected!(
            previewResult['path'] as String,
            previewResult['name'] as String,
          );
        }
      }
    } catch (e) {
      debugPrint('Error in _pickDocument: $e');
    }
  }

  // ✅ Share Location
  // ✅ Share Location
  Future<void> _shareLocation() async {
    try {
      final rootNavigator = Navigator.of(context, rootNavigator: true);
      Navigator.of(context).pop();
      await Future.delayed(const Duration(milliseconds: 300));

      final result = await rootNavigator.push<Map<String, dynamic>>(
        MaterialPageRoute(
          builder: (context) => const ReusableLocationPicker(
            googleMapsApiKey: "AIzaSyByCpjcEQ7hxgWJZ7QFRO_2XPqkfEyVNk4",
          ),
        ),
      );

      if (result != null && widget.onLocationSelected != null) {
        widget.onLocationSelected!(
          result['latitude'] as double? ?? 0.0,
          result['longitude'] as double? ?? 0.0,
          result['url'] as String? ?? result['placeUrl'] as String? ?? '',
          result['city'] as String? ?? 'Unknown',
          result['cityAr'] as String? ??
              result['city'] as String? ??
              'غير معروف',
          result['area'] as String? ?? result['address'] as String? ?? '',
          result['areaAr'] as String? ?? '',
          result['country'] as String? ?? '',
          result['region'] as String? ?? '',
          result['placeUrl'] as String? ?? '',
          result['nameAr'] as String? ?? result['city'] as String? ?? 'موقع',
        );
      }
    } catch (e) {
      debugPrint('Error in _shareLocation: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.zero,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: EdgeInsets.only(top: 12.h),
              width: 44.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: const Color(0xFF797979),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 35.h),

            Padding(
              padding: EdgeInsets.zero,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  AttachmentOptionsWidget(
                    image: SvgPicture.asset(AppImages.camera),
                    label: 'Take Photo',
                    color: const Color(0xFFFFE29A),
                    onTap: _takePhoto,
                  ),
                  AttachmentOptionsWidget(
                    image: SvgPicture.asset(AppImages.document),
                    label: 'Document',
                    color: const Color(0xFFEAF2FF),
                    onTap: _pickDocument,
                  ),
                  AttachmentOptionsWidget(
                    image: SvgPicture.asset(AppImages.locationIcon),
                    label: 'Location',
                    color: const Color(0xFFEF9A9A),
                    onTap: _shareLocation,
                  ),
                  AttachmentOptionsWidget(
                    image: SvgPicture.asset(AppImages.photoIcon),
                    label: 'Photo',
                    color: const Color(0xFFA7ECC7),
                    onTap: _pickImageFromGallery,
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }
}
