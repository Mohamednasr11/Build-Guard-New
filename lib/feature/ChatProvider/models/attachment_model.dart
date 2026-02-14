import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/ChatProvider/presentation/screens/document_preview.dart';
import 'package:build_guard/feature/ChatProvider/presentation/screens/image_preview_screen.dart';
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
  final VoidCallback? onLocationSelected;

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
    VoidCallback? onLocationSelected,
  }) {
    print(' AttachmentModal.show() called');
    print(' onImageSelected: ${onImageSelected != null}');
    print(' onDocumentSelected: ${onDocumentSelected != null}');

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
      print('📸 Step 1: Take photo button clicked');

      final rootNavigator = Navigator.of(context, rootNavigator: true);
      Navigator.of(context).pop();

      await Future.delayed(const Duration(milliseconds: 300));

      print(' Step 2: Opening camera...');
      final String? photoPath = await rootNavigator.push<String>(
        MaterialPageRoute(builder: (context) => const CameraWidgetSetUp()),
      );

      print(' Step 3: Photo path: $photoPath');

      if (photoPath != null) {
        print(' Step 4: Opening preview screen...');

        final result = await rootNavigator.push<Map<String, dynamic>>(
          MaterialPageRoute(
            builder: (context) => ImagePreviewScreen(imagePath: photoPath),
          ),
        );

        print(' Step 5: Preview result: $result');

        if (result != null && widget.onImageSelected != null) {
          print(' Step 6: Calling onImageSelected callback');
          widget.onImageSelected!(
            result['path'] as String,
            result['caption'] as String?,
          );
          print(' Step 7: Done! ');
        } else {
          print('🔴 Result is null or callback not provided');
        }
      } else {
        print('🔴 Photo path is null');
      }
    } catch (e, stackTrace) {
      print('🔴 Error in _takePhoto: $e');
      print('🔴 StackTrace: $stackTrace');
    }
  }

  Future<void> _pickImageFromGallery() async {
    try {
      print(' Step 1: Gallery button clicked');

      final rootNavigator = Navigator.of(context, rootNavigator: true);

      Navigator.of(context).pop();

      // Wait for modal to close
      await Future.delayed(const Duration(milliseconds: 300));

      print(' Step 2: Opening image picker...');
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      print(' Step 3: Image picked: ${image?.path}');

      if (image != null) {
        print(' Step 4: Opening preview screen...');
        print(' Image path: ${image.path}');

        final result = await rootNavigator.push<Map<String, dynamic>>(
          MaterialPageRoute(
            builder: (context) {
              print(' Building ImagePreviewScreen...');
              return ImagePreviewScreen(imagePath: image.path);
            },
          ),
        );

        print(' Step 5: Preview returned: $result');

        if (result != null) {
          print('   Step 6: Result data:');
          print('   - Path: ${result['path']}');
          print('   - Caption: ${result['caption']}');

          if (widget.onImageSelected != null) {
            print(' Step 7: Calling callback...');
            widget.onImageSelected!(
              result['path'] as String,
              result['caption'] as String?,
            );
            print(' Step 8: Done! ');
          } else {
            print('🔴 onImageSelected callback is null!');
          }
        } else {
          print('🔴 User cancelled or result is null');
        }
      } else {
        print('🔴 No image selected');
      }
    } catch (e, stackTrace) {
      print('🔴 Error in _pickImageFromGallery: $e');
      print('🔴 StackTrace: $stackTrace');
    }
  }

  Future<void> _pickDocument() async {
    try {
      print(' Step 1: Document button clicked');

      final rootNavigator = Navigator.of(context, rootNavigator: true);
      Navigator.of(context).pop();

      await Future.delayed(const Duration(milliseconds: 300));
      print(' Step 2: Opening file picker...');
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'txt', 'xls', 'xlsx'],
        allowMultiple: false,
      );

      print(' Step 3: File picked: ${result?.files.first.name}');

      if (result != null && result.files.isNotEmpty) {
        final file = result.files.first;
        print('   Step 4: Opening preview screen...');
        print('   - Path: ${file.path}');
        print('   - Name: ${file.name}');

        final previewResult = await rootNavigator.push<Map<String, dynamic>>(
          MaterialPageRoute(
            builder: (context) => DocumentPreviewScreen(
              documentPath: file.path!,
              documentName: file.name,
            ),
          ),
        );

        print(' Step 5: Preview result: $previewResult');

        if (previewResult != null && widget.onDocumentSelected != null) {
          print(' Step 6: Calling callback...');
          widget.onDocumentSelected!(
            previewResult['path'] as String,
            previewResult['name'] as String,
          );
          print(' Step 7: Done! ');
        } else {
          print('🔴 Result is null or callback not provided');
        }
      } else {
        print('🔴 No file selected');
      }
    } catch (e, stackTrace) {
      print('🔴 Error in _pickDocument: $e');
      print('🔴 StackTrace: $stackTrace');
    }
  }

  void _shareLocation() {
    Navigator.of(context).pop();
    if (widget.onLocationSelected != null) {
      widget.onLocationSelected!();
    } else {
      print('🔴 onLocationSelected callback is null!');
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
                    onTap: () {
                      print('👆 Camera button tapped');
                      _takePhoto();
                    },
                  ),
                  AttachmentOptionsWidget(
                    image: SvgPicture.asset(AppImages.document),
                    label: 'Document',
                    color: const Color(0xFFEAF2FF),
                    onTap: () {
                      print('👆 Document button tapped');
                      _pickDocument();
                    },
                  ),
                  AttachmentOptionsWidget(
                    image: SvgPicture.asset(AppImages.locationIcon),
                    label: 'Location',
                    color: const Color(0xFFEF9A9A),
                    onTap: () {
                      print('👆 Location button tapped');
                      _shareLocation();
                    },
                  ),
                  AttachmentOptionsWidget(
                    image: SvgPicture.asset(AppImages.photoIcon),
                    label: 'Photo',
                    color: const Color(0xFFA7ECC7),
                    onTap: () {
                      print('👆 Photo button tapped');
                      _pickImageFromGallery();
                    },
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
