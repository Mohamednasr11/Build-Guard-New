import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/Profileprovider/viewmodel/profile_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeaderSection extends StatelessWidget {
  final ProfileViewModel viewModel;

  const HeaderSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(color: Color(0xffe0e0e0)),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Back Button
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 8.w, top: 8.h),
                child: IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.black87),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),

            SizedBox(height: 8.h),

            // Profile Image with Verified Badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 120.w,
                  height: 120.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4.w),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .1),
                        blurRadius: 10.r,
                        offset: Offset(0.w, 5.h),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      viewModel.displayImage,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Verified Badge
                if (viewModel.isVerified)
                  Positioned(
                    bottom: 5.h,
                    right: 5.w,
                    child: Container(
                      padding: EdgeInsets.all(2.r),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        AppImages.verified,
                        width: 24.w,
                        height: 24.h,
                      ),
                    ),
                  ),
              ],
            ),

            SizedBox(height: 16.h),

            // Name
            Text(
              viewModel.displayName,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 22.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: 4.h),

            // Profession
            Text(
              viewModel.displayProfession,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: Colors.grey[600],
              ),
            ),

            SizedBox(height: 12.h),

            // Rating
            if (viewModel.hasRating)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.star, size: 20.sp, color: const Color(0xFFFFA000)),
                  SizedBox(width: 4.w),
                  Text(
                    viewModel.ratingText,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    viewModel.displayReviewCount,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),

            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}