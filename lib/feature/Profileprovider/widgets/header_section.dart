import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/Profileprovider/viewmodel/profile_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeaderSection extends StatelessWidget {
  final ProfileViewModel viewModel;

  const HeaderSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.shortestSide >= 600;

    final double avatarSize = isTablet ? 160.w : 120.w;
    final double nameFontSize = isTablet ? 26.sp : 22.sp;
    final double professionFontSize = isTablet ? 18.sp : 16.sp;

    return Container(
      width: double.infinity,
      color: const Color(0xffe0e0e0),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            /// 🔙 Back Button
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 8.w, top: 8.h),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black87),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),

            SizedBox(height: 12.h),

            /// 👤 Profile Image + Verified
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: avatarSize,
                  height: avatarSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 5.w),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .1),
                        blurRadius: 10.r,
                        offset: const Offset(0, 5),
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

                /// ✅ Verified Badge
                if (viewModel.isVerified)
                  Positioned(
                    bottom: 6.h,
                    right: 6.w,
                    child: Container(
                      padding: EdgeInsets.all(3.r),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        AppImages.verified,
                        width: isTablet ? 28.w : 24.w,
                        height: isTablet ? 28.h : 24.h,
                      ),
                    ),
                  ),
              ],
            ),

            SizedBox(height: 16.h),

            /// 🧑 Name
            Text(
              viewModel.displayName,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: nameFontSize,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: 6.h),

            /// 💼 Profession
            Text(
              viewModel.displayProfession,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: professionFontSize,
                fontWeight: FontWeight.w400,
                color: Colors.grey[600],
              ),
            ),

            SizedBox(height: 12.h),

            /// ⭐ Rating
            if (viewModel.hasRating)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.star,
                    size: isTablet ? 22.sp : 20.sp,
                    color: const Color(0xFFFFA000),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    viewModel.ratingText,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: isTablet ? 16.sp : 15.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    viewModel.displayReviewCount,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: isTablet ? 16.sp : 15.sp,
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
