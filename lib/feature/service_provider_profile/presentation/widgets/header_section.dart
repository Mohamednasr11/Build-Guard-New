import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/service_provider_profile/viewmodel/profile_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/routes/route.dart';

class HeaderSection extends StatelessWidget {
  final ProfileViewModel viewModel;
  final VoidCallback? onEditReturn;
  final String? userRole;

  const HeaderSection({
    super.key,
    required this.viewModel,
    this.onEditReturn,
    this.userRole,
  });

  @override
  Widget build(BuildContext context) {
    final double avatarSize = 120.w;
    final double nameFontSize = 22.sp;
    final double professionFontSize = 16.sp;

    return Container(
      width: double.infinity,
      color: const Color(0xffe0e0e0),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: [
              // ─── زر الإعدادات والتعديل (يظهر فقط لمزودي الخدمة role == 1 أو ENGINEER) ───
              if (userRole != '1' && userRole != 'ENGINEER' && userRole != 'PROVIDER')
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back_outlined,
                      size: 30,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                )
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            // منطق فتح الإعدادات هنا
                          },
                          child: SvgPicture.asset(
                            AppIcons.settingProfilePro,
                            width: 20.w,
                            height: 20.h,
                          ),
                        ),
                        if (userRole == 'ENGINEER') ...[
                          SizedBox(width: 20.w),
                          InkWell(
                            onTap: () {
                              Navigator.pushNamed(context, AppRoute.addProviderScreen);
                            },
                            child: Icon(
                              Icons.person_add_alt_1,
                              size: 24.w,
                              color: const Color(0xFF013958),
                            ),
                          ),
                        ],
                      ],
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoute.editProviderProfile,
                          arguments: viewModel,
                        ).then((value) {
                          if (value == true && onEditReturn != null) {
                            onEditReturn!();
                          }
                        });
                      },
                      child: SvgPicture.asset(
                        AppIcons.editProfilePro,
                        width: 18.w,
                        height: 18.h,
                      ),
                    ),
                  ],
                ),

              SizedBox(height: 12.h),

              // ─── الصورة الشخصية وشارة التحقق ───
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
                          width: 24.w,
                          height: 24.h,
                        ),
                      ),
                    ),
                ],
              ),

              SizedBox(height: 16.h),

              // ─── الاسم والتخصص ───
              Text(
                viewModel.displayName,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: nameFontSize,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1B2228),
                ),
              ),

              SizedBox(height: 6.h),

              Text(
                viewModel.displayProfession,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: professionFontSize,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey[600],
                ),
              ),

              SizedBox(height: 12.h),

              // ─── التقييم (يظهر فقط إذا وجد) ───
              if (viewModel.hasRating)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(AppImages.star, width: 18.w, height: 18.h),
                    SizedBox(width: 4.w),
                    Text(
                      viewModel.ratingText,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1B2228),
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      viewModel.displayReviewCount,
                      style: TextStyle(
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
      ),
    );
  }
}