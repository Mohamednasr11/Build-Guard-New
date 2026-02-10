import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/ChatProvider/viewmodel/message_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class TextBubbleChat extends StatelessWidget {
  final MessageViewModel viewModel;

  const TextBubbleChat({super.key, required this.viewModel});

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
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 10.h,
        ),
        decoration: BoxDecoration(
          color: viewModel.bubbleColor,
          borderRadius: _bubbleRadius(),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              viewModel.displayMessageText,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14.sp,
                color: viewModel.textColor,
              ),
            ),
            SizedBox(height: 4.h),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  viewModel.displayDate,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10.sp,
                    color: viewModel.timeColor,
                  ),
                ),
                if (viewModel.displaySentByMe) ...[
                  SizedBox(width: 4.w),
                  SvgPicture.asset(
                    AppImages.checkReadIcon,
                    width: 12.w,
                    height: 12.h,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}