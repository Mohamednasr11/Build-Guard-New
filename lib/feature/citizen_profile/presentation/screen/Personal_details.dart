import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/di/service_locator.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_app_bar.dart';
import 'package:build_guard/feature/citizen_profile/presentation/cubit/profile_cubit.dart';
import 'package:build_guard/feature/citizen_profile/presentation/widget/CustomBodyPersonalDetails.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PersonalDetails extends StatelessWidget {
  final ProfileCubit? profileCubit;

  const PersonalDetails({super.key,this.profileCubit});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: profileCubit ?? getIt<ProfileCubit>()..getProfile(),
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SignUpCustomAppBar(title: "Personal Details".tr()),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: CustomBodyPersonalDetails(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
