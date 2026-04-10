import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/citizen_profile/presentation/widget/BodyProfileCitizen.dart';
import 'package:flutter/material.dart';

class ProfilePageCitizen extends StatelessWidget {
  const ProfilePageCitizen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: BodyProfileCitizen(),
    );
  }
}
