import 'dart:io';

import 'package:build_guard/core/constant/images_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ImagePreviewScreen extends StatefulWidget {
  final String imagePath;
  final String? caption;

  const ImagePreviewScreen({required this.imagePath, this.caption, super.key});

  @override
  State<ImagePreviewScreen> createState() => _ImagePreviewScreenState();
}

class _ImagePreviewScreenState extends State<ImagePreviewScreen> {
  final TextEditingController _captionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.caption != null) {
      _captionController.text = widget.caption!;
    }
  }

  @override
  void dispose() {
    super.dispose();
    _captionController.dispose();
  }

  void _sendImage() {
    Navigator.pop(context, {
      'path': widget.imagePath,
      'caption': _captionController.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Preview',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          // Image Preview
          Expanded(
            child: Center(
              child: InteractiveViewer(
                minScale: 0.2,
                maxScale: 2.0,
                child: Image.file(File(widget.imagePath),
                    fit: BoxFit.contain),
              ),
            ),
          ),

          // Caption Input + Send Button
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  // Caption Input
                  Expanded(
                    child: TextField(
                      controller: _captionController,
                      style: TextStyle(color: Colors.white, fontSize: 16.sp),
                      decoration: InputDecoration(
                        hintText: 'Add a caption...',
                        hintStyle: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 16.sp,
                        ),
                        border: InputBorder.none,
                      ),
                      maxLines: null,
                    ),
                  ),
                  SizedBox(width: 12.w),

                  // Send Button
                  GestureDetector(
                    onTap: _sendImage,
                    child: Container(
                      width: 48.w,
                      height: 48.w,
                      decoration: const BoxDecoration(
                        color: Color(0xFF013958),
                        shape: BoxShape.circle,
                      ),
                      child: Center(child: SvgPicture.asset(AppImages.sendButtonChat, width: 24.w,height: 24.h,)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
