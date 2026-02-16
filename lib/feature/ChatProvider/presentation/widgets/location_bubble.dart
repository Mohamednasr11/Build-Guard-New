import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/ChatProvider/presentation/screens/location_picker_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../viewmodel/message_view_model.dart';

class LocationBubbleChat extends StatelessWidget {
  final MessageViewModel viewModel;

  const LocationBubbleChat({super.key, required this.viewModel});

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

  void _openLocationInMaps() async {
    final url = viewModel.message.mapUrl;
    if (url != null && await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  String _getStaticMapImage() {
    if (viewModel.message.latitude == null ||
        viewModel.message.longitude == null) {
      return 'https://maps.googleapis.com/maps/api/staticmap?center=30.0444,31.2357&zoom=14&size=300x150&maptype=roadmap&markers=color:red%7C30.0444,31.2357&key=YOUR_API_KEY';
    }

    final lat = viewModel.message.latitude;
    final long = viewModel.message.longitude;

    return 'https://maps.googleapis.com/maps/api/staticmap?center=$lat,$long&zoom=15&size=300x150&maptype=roadmap&markers=color:red%7C$lat,$long&key=YOUR_API_KEY';
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: viewModel.displaySentByMe
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: GestureDetector(
        onTap: _openLocationInMaps,
        child: Container(
          constraints: BoxConstraints(maxWidth: 280.w),
          decoration: BoxDecoration(
            color: viewModel.bubbleColor,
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
              // ✅ صورة الموقع (Static Map)
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  topRight: Radius.circular(16.r),
                ),
                child: Image.network(
                  _getStaticMapImage(),
                  height: 150.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 150.h,
                      color: Colors.grey[300],
                      child: Center(
                        child: Icon(
                          Icons.map,
                          size: 40.sp,
                          color: Colors.grey[600],
                        ),
                      ),
                    );
                  },
                ),
              ),

              Padding(
                padding: EdgeInsets.all(12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          color: viewModel.displaySentByMe
                              ? Colors.white
                              : const Color(0xFF013958),
                          size: 18.sp,
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          'Location',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: viewModel.textColor,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 8.h),

                    // City
                    Text(
                      viewModel.displayCity ?? 'Mountain View',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: viewModel.textColor,
                      ),
                    ),

                    if (viewModel.displayCityAr != null) ...[
                      SizedBox(height: 2.h),
                      Text(
                        viewModel.displayCityAr!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14.sp,
                          color: viewModel.textColor.withOpacity(0.9),
                        ),
                      ),
                    ],

                    SizedBox(height: 4.h),

                    // Country - Region
                    Row(
                      children: [
                        Text(
                          viewModel.displayCountry ?? 'United States',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: viewModel.textColor.withOpacity(0.8),
                          ),
                        ),
                        if (viewModel.displayRegion != null) ...[
                          Text(
                            ' - ',
                            style: TextStyle(
                              color: viewModel.textColor.withOpacity(0.5),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              viewModel.displayRegion!,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12.sp,
                                color: viewModel.textColor.withOpacity(0.7),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ],
                    ),

                    SizedBox(height: 6.h),

                    // Place URL
                    Text(
                      viewModel.displayPlaceUrl ?? 'https://maps.google.com/',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.sp,
                        color: viewModel.displaySentByMe
                            ? Colors.white.withOpacity(0.9)
                            : Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(height: 8.h),

                    // Footer with Tap to view + Time
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Tap to view
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            GestureDetector(
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const LocationPickerScreen(),
                                ),
                              ),
                              child: Icon(
                                Icons.touch_app,
                                size: 12.sp,
                                color: viewModel.timeColor,
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              'Tap to view',
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: viewModel.timeColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),

                        // Time + Status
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
                                width: 16.w,
                                height: 16.h,
                              ),
                            ],
                          ],
                        ),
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
