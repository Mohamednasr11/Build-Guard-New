import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback onBookNow;
  final VoidCallback onChat;
  final bool isProviderAvailable;

  const ActionButtons({
    super.key,
    required this.onBookNow,
    required this.onChat,
    required this.isProviderAvailable,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 16.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.r),
          topRight: Radius.circular(24.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .08),
            blurRadius: 10.r,
            offset: Offset(0, -4.h),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Chat Button (Outlined)
            Expanded(
              flex: 1,
              child: SizedBox(
                height: 54.h,
                child: OutlinedButton(
                  onPressed: onChat,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: const Color(0xff797979).withValues(alpha: 0.5),
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    'Chat',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff121212),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(width: 12.w),

            // Book Now Button (Filled)
            Expanded(
              flex: 2,
              child: SizedBox(
                height: 54.h,
                child: ElevatedButton(
                  onPressed: isProviderAvailable ? onBookNow : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFB8500),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    disabledBackgroundColor: Colors.grey[300],
                  ),
                  child: Text(
                    'Book Now',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
