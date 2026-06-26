import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/service_provider_profile/viewmodel/profile_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeaderSection extends StatelessWidget {
  final ProfileViewModel viewModel;
  final String? userRole;

  const HeaderSection({super.key, required this.viewModel, this.userRole});

  @override
  Widget build(BuildContext context) {

    final double avatarSize =  120.w;
    final double nameFontSize = 22.sp;
    final double professionFontSize = 16.sp;

    return Container(
      width: double.infinity,
      color: const Color(0xffe0e0e0),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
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
                if (userRole == 'ENGINEER')
                  Padding(
                    padding: EdgeInsets.only(right: 16.w, top: 8.h),
                    child: InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, AppRoute.addProviderScreen);
                      },
                      child: Icon(
                        Icons.person_add_alt_1,
                        size: 24.w,
                        color: const Color(0xFF013958),
                      ),
                    ),
                  ),
              ],
            ),

            SizedBox(height: 12.h),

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
                        width:  24.w,
                        height: 24.h,
                      ),
                    ),
                  ),
              ],
            ),

            SizedBox(height: 16.h),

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

            if (viewModel.hasRating)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(AppImages.star),
                  Text(
                    viewModel.ratingText,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize:  15.sp,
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
