import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/constant/images_const.dart';
import '../../viewmodel/message_view_model.dart';

class LocationBubbleChat extends StatelessWidget {
  final MessageViewModel viewModel;

  const LocationBubbleChat({super.key, required this.viewModel});

  BorderRadius _bubbleRadius() {
    return BorderRadius.only(
      topLeft: Radius.circular(12.r),
      topRight: Radius.circular(12.r),
      bottomLeft: viewModel.displaySentByMe ? Radius.circular(12.r) : const Radius.circular(0),
      bottomRight: viewModel.displaySentByMe ? const Radius.circular(0) : Radius.circular(12.r),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double lat = viewModel.message.latitude ?? 30.0444;
    final double lng = viewModel.message.longitude ?? 31.2357;

    return Align(
      alignment: viewModel.displaySentByMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
        constraints: BoxConstraints(maxWidth: 0.75.sw),
        decoration: BoxDecoration(
          color: viewModel.bubbleColor,
          borderRadius: _bubbleRadius(),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
              child: SizedBox(
                height: 160.h,
                width: double.infinity,
                child: GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: LatLng(lat, lng),
                    zoom: 15,
                  ),
                  liteModeEnabled: true,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  mapToolbarEnabled: false,
                  markers: {
                    Marker(
                      markerId: MarkerId(viewModel.message.id),
                      position: LatLng(lat, lng),
                    ),
                  },
                  onTap: (_) async {
                    final url = "https://www.google.com/maps/search/?api=1&query=$lat,$lng";
                    if (await canLaunchUrl(Uri.parse(url))) {
                      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
                    }
                  },
                ),
              ),
            ),

            InkWell(
              onTap: () async {
                final url = "https://www.google.com/maps/search/?api=1&query=$lat,$lng";
                if (await canLaunchUrl(Uri.parse(url))) {
                  await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
                }
              },
              child: Padding(
                padding: EdgeInsets.fromLTRB(10.w, 8.h, 10.w, 6.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      viewModel.message.messageText.isNotEmpty
                          ? viewModel.message.messageText
                          : 'Shared Location',
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: viewModel.textColor,
                      ),
                      maxLines:3 ,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          viewModel.displayDate,
                          style: TextStyle(
                            fontSize: 10.sp,
                            color: viewModel.textColor.withOpacity(0.6),
                          ),
                        ),
                        // إضافة علامة الصح لو أنا المرسل
                        if (viewModel.displaySentByMe) ...[
                          SizedBox(width: 4.w),
                          SvgPicture.asset(
                            AppImages.checkReadIcon,
                            width: 14.w,
                            colorFilter: ColorFilter.mode(
                                viewModel.textColor.withOpacity(0.6),
                                BlendMode.srcIn
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}