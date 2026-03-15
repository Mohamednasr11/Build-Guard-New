import 'package:build_guard/core/constant/images_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../viewmodel/message_view_model.dart';

class LocationBubbleChat extends StatelessWidget {
  final MessageViewModel viewModel;

  // تأكد من تفعيل "Maps Static API" في الـ Google Console
  static const String _googleMapsApiKey = "AIzaSyByCpjcEQ7hxgWJZ7QFRO_2XPqkfEyVNk4";

  const LocationBubbleChat({super.key, required this.viewModel});

  BorderRadius _bubbleRadius() {
    return BorderRadius.only(
      topLeft: Radius.circular(12.r),
      topRight: Radius.circular(12.r),
      bottomLeft: viewModel.displaySentByMe ? Radius.circular(12.r) : Radius.circular(0),
      bottomRight: viewModel.displaySentByMe ? Radius.circular(0) : Radius.circular(12.r),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lat = viewModel.message.latitude ?? 30.0444;
    final long = viewModel.message.longitude ?? 31.2357;

    // رابط الصورة الثابتة
    final staticMapUrl = 'https://maps.googleapis.com/maps/api/staticmap?center=$lat,$long&zoom=15&size=400x200&scale=2&markers=color:red%7C$lat,$long&key=$_googleMapsApiKey';

    return Align(
      alignment: viewModel.displaySentByMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
        constraints: BoxConstraints(maxWidth: 0.75.sw),
        decoration: BoxDecoration(
          color: viewModel.bubbleColor,
          borderRadius: _bubbleRadius(),
        ),
        child: InkWell(
          onTap: () async {
            final url = viewModel.message.mapUrl ?? "https://www.google.com/maps/search/?api=1&query=$lat,$long";
            if (await canLaunchUrl(Uri.parse(url))) {
              await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
            }
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. الخريطة مع معالجة الأخطاء
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
                child: Image.network(
                  staticMapUrl,
                  height: 140.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    // سيطبع لك السبب الحقيقي في الـ Terminal (مثلاً: Billing disabled أو API key expired)
                    debugPrint('❌ Static Map Error: $error');
                    return Container(
                      height: 140.h,
                      color: Colors.blueGrey[50],
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.map_outlined, color: Colors.blueGrey[200], size: 35.sp),
                            SizedBox(height: 4.h),
                            Text("Map preview unavailable",
                                style: TextStyle(color: Colors.blueGrey[300], fontSize: 10.sp)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // 2. بيانات الموقع
              Padding(
                padding: EdgeInsets.fromLTRB(10.w, 8.h, 10.w, 4.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      viewModel.displayCity ?? 'Shared Location',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: viewModel.textColor,
                      ),
                    ),
                    if (viewModel.displayRegion != null)
                      Text(
                        viewModel.displayRegion!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 12.sp,
                            color: viewModel.textColor.withOpacity(0.7)
                        ),
                      ),

                    SizedBox(height: 4.h),

                    // 3. الوقت والحالة (تحت على اليمين)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          viewModel.displayDate,
                          style: TextStyle(fontSize: 10.sp, color: viewModel.timeColor),
                        ),
                        if (viewModel.displaySentByMe) ...[
                          SizedBox(width: 4.w),
                          SvgPicture.asset(
                            AppImages.checkReadIcon,
                            width: 15.w,
                            // تم استخدام srcIn لضمان ظهور الأيقونة بلون سليم (بدون مربع أبيض)
                            colorFilter: ColorFilter.mode(viewModel.timeColor, BlendMode.srcIn),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}