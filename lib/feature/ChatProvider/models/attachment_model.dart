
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
    debugPrint('--- [AttachmentModal] _takePhoto started ---');
    try {
      // 1. احفظ المرجع للـ Navigator والـ Callback قبل إغلاق القائمة
      final navigator = Navigator.of(context, rootNavigator: true);
      final onImageSelected = widget.onImageSelected;

      // 2. أغلق القائمة السفلية
      debugPrint('[AttachmentModal] Closing bottom sheet');
      Navigator.of(context).pop();

      // 3. انتظر قليلاً لضمان اكتمال حركة الإغلاق
      await Future.delayed(const Duration(milliseconds: 300));

      // 4. افتح شاشة الكاميرا باستخدام الـ navigator المحفوظ (بدون mounted لأننا أغلقنا القائمة)
      debugPrint('[AttachmentModal] Navigating to CameraWidgetSetUp');
      final String? photoPath = await navigator.push<String>(
        MaterialPageRoute(builder: (context) => const CameraWidgetSetUp()),
      );
      debugPrint('[AttachmentModal] Camera result photoPath: $photoPath');

      if (photoPath != null) {
        // 5. افتح شاشة المعاينة
        debugPrint('[AttachmentModal] Navigating to ImagePreviewScreen');
        final result = await navigator.push<Map<String, dynamic>>(
          MaterialPageRoute(
            builder: (context) => ImagePreviewScreen(imagePath: photoPath),
          ),
        );
        debugPrint('[AttachmentModal] Preview result: $result');

        if (result != null && onImageSelected != null) {
          debugPrint('[AttachmentModal] Calling onImageSelected callback');
          onImageSelected(
            result['path'] as String,
            result['caption'] as String?,
          );
        }
      }
    } catch (e) {
      debugPrint('--- [AttachmentModal] Error in _takePhoto: $e ---');
    }
  }

  Future<void> _pickImageFromGallery() async {
    debugPrint('--- [AttachmentModal] _pickImageFromGallery started ---');
    try {
      final navigator = Navigator.of(context, rootNavigator: true);
      final onImageSelected = widget.onImageSelected;

      debugPrint('[AttachmentModal] Closing bottom sheet');
      Navigator.of(context).pop();
      await Future.delayed(const Duration(milliseconds: 300));

      debugPrint('[AttachmentModal] Picking image from gallery');
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      debugPrint('[AttachmentModal] Gallery result: ${image?.path}');

      if (image != null) {
        debugPrint('[AttachmentModal] Navigating to ImagePreviewScreen');
        final result = await navigator.push<Map<String, dynamic>>(
          MaterialPageRoute(
            builder: (context) => ImagePreviewScreen(imagePath: image.path),
          ),
        );
        debugPrint('[AttachmentModal] Preview result: $result');

        if (result != null && onImageSelected != null) {
          debugPrint('[AttachmentModal] Calling onImageSelected callback');
          onImageSelected(
            result['path'] as String,
            result['caption'] as String?,
          );
        }
      }
    } catch (e) {
      debugPrint('--- [AttachmentModal] Error in _pickImageFromGallery: $e ---');
    }
  }

  Future<void> _pickDocument() async {
    debugPrint('--- [AttachmentModal] _pickDocument started ---');
    try {
      final navigator = Navigator.of(context, rootNavigator: true);
      final onDocumentSelected = widget.onDocumentSelected;

      debugPrint('[AttachmentModal] Closing bottom sheet');
      Navigator.of(context).pop();
      await Future.delayed(const Duration(milliseconds: 300));

      debugPrint('[AttachmentModal] Picking document');
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'txt', 'xls', 'xlsx'],
        allowMultiple: false,
      );
      debugPrint('[AttachmentModal] FilePicker result: ${result?.files.first.name}');

      if (result != null && result.files.isNotEmpty) {
        final file = result.files.first;
        debugPrint('[AttachmentModal] Navigating to DocumentPreviewScreen: ${file.path}');

        final previewResult = await navigator.push<Map<String, dynamic>>(
          MaterialPageRoute(
            builder: (context) => DocumentPreviewScreen(
              documentPath: file.path!,
              documentName: file.name,
            ),
          ),
        );
        debugPrint('[AttachmentModal] Document preview result: $previewResult');

        if (previewResult != null && onDocumentSelected != null) {
          debugPrint('[AttachmentModal] Calling onDocumentSelected callback');
          onDocumentSelected(
            previewResult['path'] as String,
            previewResult['name'] as String,
          );
        }
      }
    } catch (e) {
      debugPrint('--- [AttachmentModal] Error in _pickDocument: $e ---');
    }
  }

  // ✅ Share Location
  Future<void> _shareLocation() async {
    debugPrint('--- [AttachmentModal] _shareLocation started ---');
    try {
      final navigator = Navigator.of(context, rootNavigator: true);
      final onLocationSelected = widget.onLocationSelected;

      debugPrint('[AttachmentModal] Closing bottom sheet');
      Navigator.of(context).pop();
      await Future.delayed(const Duration(milliseconds: 300));

      debugPrint('[AttachmentModal] Navigating to LocationPicker');
      final result = await navigator.push<Map<String, dynamic>>(
        MaterialPageRoute(
          builder: (context) => const ReusableLocationPicker(
            googleMapsApiKey: "AIzaSyByCpjcEQ7hxgWJZ7QFRO_2XPqkfEyVNk4",
          ),
        ),
      );
      debugPrint('[AttachmentModal] Location result: $result');

      if (result != null && onLocationSelected != null) {
        debugPrint('[AttachmentModal] Calling onLocationSelected callback');
        onLocationSelected(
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
      debugPrint('--- [AttachmentModal] Error in _shareLocation: $e ---');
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
