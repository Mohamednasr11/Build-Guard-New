import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'location_cancel_button.dart';
import 'location_send_button.dart';

class LocationActionButtons extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onSend;

  const LocationActionButtons({
    super.key,
    required this.onCancel,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              flex: 1,
                child: LocationCancelButton(onPressed: onCancel)),
            SizedBox(width: 12.w),
            Expanded(
                flex: 1,
                child: LocationSendButton(onPressed: onSend)),
          ],
        ),
      ),
    );
  }
}