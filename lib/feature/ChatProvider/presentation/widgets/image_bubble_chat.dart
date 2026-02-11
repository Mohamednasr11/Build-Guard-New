import 'package:build_guard/feature/ChatProvider/viewmodel/message_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: viewModel.displaySentByMe
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: _bubbleRadius(),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .1),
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
              Image.network(
                viewModel.displayFileUrl ?? '',
                width: 200.w,
                height: 200.w,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 200.w,
                    height: 200.w,
                    color: Colors.grey[300],
                    child: Icon(
                      Icons.image,
                      size: 48.sp,
                      color: Colors.grey[600],
                    ),
                  );
                },
              ),
              if (viewModel.displayMessageText.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(8.w),
                  color: Colors.black.withValues(alpha: .5),
                  child: Text(
                    viewModel.displayMessageText,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      color: Colors.white,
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