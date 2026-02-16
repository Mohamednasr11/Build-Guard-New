import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'location_icon_widget.dart';
import 'location_open_maps_button.dart';

class LocationContent extends StatelessWidget {
  final VoidCallback onOpenMaps;

  const LocationContent({
    super.key,
    required this.onOpenMaps,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const LocationIconWidget(),
              SizedBox(height: 32.h),
              LocationOpenMapsButton(onPressed: onOpenMaps),
            ],
          ),
        ),
      ),
    );
  }
}