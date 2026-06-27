import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/ChatProvider/viewmodel/message_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

class FileBubbleChat extends StatelessWidget {
  final MessageViewModel viewModel;

  const FileBubbleChat({
    super.key,
    required this.viewModel,
  });

  BorderRadius _bubbleRadius() {
    if (viewModel.displaySentByMe) {
      return BorderRadius.only(
        topLeft: Radius.circular(16.r),
        topRight: Radius.circular(16.r),
        bottomLeft: Radius.circular(16.r),
        bottomRight: Radius.circular(4.r),
      );
    } else {
      return BorderRadius.only(
        topLeft: Radius.circular(16.r),
        topRight: Radius.circular(16.r),
        bottomRight: Radius.circular(16.r),
        bottomLeft: Radius.circular(4.r),
      );
    }
  }

  Future<void> _openFile(BuildContext context) async {
    final fileSource = viewModel.displayFileUrl;
    final fileName = viewModel.displayFileName ?? 'document';

    if (fileSource == null || fileSource.isEmpty) return;

    try {
      String filePath = fileSource;

      // If it's Base64 (string doesn't start with /), save to temporary file first
      if (!fileSource.startsWith('/')) {
        final Uint8List bytes = base64Decode(fileSource);
        final tempDir = await getTemporaryDirectory();
        final file = File('${tempDir.path}/$fileName');
        await file.writeAsBytes(bytes);
        filePath = file.path;
      }

      await OpenFilex.open(filePath);
    } catch (e) {
      debugPrint('Error opening file: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text('Could not open file: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openFile(context),
      child: Align(
        alignment: viewModel.displaySentByMe
            ? Alignment.centerRight
            : Alignment.centerLeft,
        child: Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: _bubbleRadius(),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 📁 File Info Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Document Icon
                  Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF2FF),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: SvgPicture.asset(
                      AppImages.documentIcon,
                      width: 20.w,
                      height: 20.h,
                    ),
                  ),
                  SizedBox(width: 8.w),

                  // File Name and Status
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // File Name
                        Text(
                          viewModel.displayFileName ?? 'File',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Poppins',
                            color: const Color(0xff4D4D4D),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4.h),

                        // File Status (if any)
                        if (viewModel.displayFileStatus != null)
                          Row(
                            children: [
                              Icon(
                                viewModel.fileStatusIcon,
                                size: 12.w,
                                color: viewModel.fileStatusColor,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                viewModel.displayFileStatus!,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontFamily: 'Poppins',
                                  color: viewModel.fileStatusColor,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),

              // 📝 Additional Message (if any)
              if (viewModel.displayMessageText.isNotEmpty) ...[
                SizedBox(height: 10.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF2FF),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Center(
                    child: Text(
                      viewModel.displayMessageText,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontFamily: 'Poppins',
                        color: const Color(0xff6E6E6E),
                      ),
                    ),
                  ),
                ),
              ],

              SizedBox(height: 6.h),

              // 🕒 Date
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  viewModel.displayDate,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontFamily: 'Poppins',
                    color: const Color(0xff4D4D4D),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}