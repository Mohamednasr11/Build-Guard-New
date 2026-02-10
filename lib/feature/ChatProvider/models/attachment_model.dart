import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/attachment_options_widget.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/camera_widget_setup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AttachmentModal extends StatefulWidget {
  final Function(String)?onTakenPhoto;

  final VoidCallback onTakePhoto;
  final VoidCallback onDocument;
  final VoidCallback onLocation;
  final VoidCallback onPhoto;

  const AttachmentModal({
    super.key,
    required this.onTakePhoto,
    required this.onDocument,
    required this.onLocation,
    required this.onPhoto,
    this.onTakenPhoto,
  });

  static void show(
      BuildContext context, {
        required VoidCallback onTakePhoto,
        required VoidCallback onDocument,
        required VoidCallback onLocation,
        required VoidCallback onPhoto,
        Function(String)? onTakenPhoto,
      }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => AttachmentModal(
        onTakePhoto: onTakePhoto,
        onDocument: onDocument,
        onLocation: onLocation,
        onPhoto: onPhoto,
        onTakenPhoto: onTakenPhoto,
      ),
    );
  }

  @override
  State<AttachmentModal> createState() => _AttachmentModalState();
}

class _AttachmentModalState extends State<AttachmentModal> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              margin: EdgeInsets.only(top: 12.h),
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),

            SizedBox(height: 8.h),

            // Title
            Text(
              'Attachment modal',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),

            SizedBox(height: 24.h),

            // Attachment Options
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  AttachmentOptionsWidget(
                    image: SvgPicture.asset(AppImages.camera,),
                    label: 'Take Photo',
                    color: const Color(0xFFFFE29A),
                    onTap: () async {
                      final navigator = Navigator.of(context);
                      navigator.pop();
                      await Future.delayed(const Duration(milliseconds: 200));
                      final String? photoPath = await navigator.push(
                        MaterialPageRoute(builder: (context) => const CameraWidgetSetUp()),
                      );

                      if (photoPath != null && mounted) {
                        widget.onTakePhoto();
                        if (widget.onTakenPhoto != null) {
                          widget.onTakenPhoto!(photoPath);
                        }
                      }
                    },
                  ),
                  AttachmentOptionsWidget(
                    image: SvgPicture.asset(AppImages.document,),
                    label: 'Document',
                    color: const Color(0xFFEAF2FF),
                    onTap: () {
                      Navigator.pop(context);
                      widget.onDocument();
                    },
                  ),
                  AttachmentOptionsWidget(
                    image: SvgPicture.asset(AppImages.locationIcon),
                    label: 'Location',
                    color: const Color(0xFFEF9A9A),
                    onTap: () {
                      Navigator.pop(context);
                      widget.onLocation();
                    },
                  ),
                  AttachmentOptionsWidget(
                    image: SvgPicture.asset(AppImages.photoIcon),
                    label: 'Photo',
                    color: const Color(0xFFA7ECC7),
                    onTap: () {
                      Navigator.pop(context);
                      widget.onPhoto();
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