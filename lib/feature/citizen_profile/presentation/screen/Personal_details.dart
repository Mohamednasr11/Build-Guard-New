import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_app_bar.dart';
import 'package:build_guard/feature/citizen_profile/presentation/widget/CustomBodyPersonalDetails.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PersonalDetails extends StatelessWidget {
  const PersonalDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SignUpCustomAppBar(title: "Personal Details".tr()),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: CustomBodyPersonalDetails(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
