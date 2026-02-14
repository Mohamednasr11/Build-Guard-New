import 'dart:io';
import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/ChatProvider/viewmodel/message_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ImageBubbleChat extends StatelessWidget {
  final MessageViewModel viewModel;

  const ImageBubbleChat({super.key, required this.viewModel});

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

  void _openFullScreenImage(BuildContext context) {
    final imageUrl = viewModel.displayImageUrl;

    if (imageUrl == null || imageUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Image not found')),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            leading: IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              viewModel.displayDate,
              style: const TextStyle(color: Colors.white),
            ),
          ),
          body: Center(
            child: InteractiveViewer(
              minScale: 0.5,
              maxScale: 4.0,
              child: Image.file(
                File(imageUrl),
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.broken_image, size: 80, color: Colors.grey),
                      const SizedBox(height: 16),
                      Text(
                        'Could not load image',
                        style: TextStyle(color: Colors.grey[400]),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = viewModel.displayImageUrl;

    if (imageUrl == null || imageUrl.isEmpty) {
      return const SizedBox.shrink();
    }

    return GestureDetector(
      onTap: () => _openFullScreenImage(context),
      child: Align(
        alignment: viewModel.messageAlignment,
        child: Container(
          constraints: BoxConstraints(
            maxWidth: 250.w,
          ),
          decoration: BoxDecoration(
            borderRadius: _bubbleRadius(),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: _bubbleRadius(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.file(
                  File(imageUrl),
                  width: 250.w,
                  height: 200.w,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 250.w,
                      height: 200.w,
                      color: Colors.grey[300],
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.broken_image,
                            size: 48.sp,
                            color: Colors.grey[600],
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            'Image not found',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                if (viewModel.displayMessageText.isNotEmpty)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(8.w),
                    color: viewModel.displaySentByMe
                        ? const Color(0xFF013958)
                        : Colors.white,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        viewModel.displayMessageText,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.sp,
                          color: viewModel.displaySentByMe ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  ),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  color: viewModel.displaySentByMe
                      ? const Color(0xFF013958)
                      : Colors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        viewModel.displayDate,
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: viewModel.displaySentByMe
                              ? Colors.white70
                              : Colors.grey[600],
                        ),
                      ),
                      if (viewModel.displaySentByMe) ...[
                        SizedBox(width: 4.w),
                        SvgPicture.asset(
                          AppImages.checkReadIcon,
                          width: 16.w,
                          height: 16.h,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
