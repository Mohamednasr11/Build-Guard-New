import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/service_provider_Home/models/service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomChatAppBar extends StatelessWidget {
  final Provider provider;

  const CustomChatAppBar({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xff013958),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(8.r),
          bottomRight: Radius.circular(8.r),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 27.5.h, horizontal: 16.w),
          child: Row(
            children: [
              // Back Button
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Image.asset(
                  AppImages.backArrowChat,
                  width: 32.sp,
                  height: 32.sp,
                ),
              ),

              SizedBox(width: 18.39.w),

              // Profile Image with Online Indicator
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 42.057.w,
                    height: 42.057.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2.w),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        provider.imageUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // Online Indicator (Green Dot)
                  Positioned(
                    bottom: -2.h,
                    right: -2.w,
                    child: Container(
                      width: 12.w,
                      height: 12.h,
                      decoration: const BoxDecoration(
                        color: Color(0xff22D073),
                        shape: BoxShape.circle,
                        border: Border.fromBorderSide(
                          BorderSide(color: Color(0xff013958), width: 2),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(width: 12.w),

              // Provider Name
              Expanded(
                child: Text(
                  provider.name,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              SizedBox(width: 16.w),

              // Call Button
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.green,
                      content: Text(
                        'Calling ${provider.name}...',
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                child: Container(
                  width: 42.w,
                  height: 42.h,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .2),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Image.asset(
                      AppImages.phone,
                      width: 21.127.w,
                      height: 20.042.h,
                    ),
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