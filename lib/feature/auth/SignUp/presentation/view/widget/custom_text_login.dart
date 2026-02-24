import 'package:build_guard/core/constant/color_const.dart';
import 'package:flutter/material.dart';

class CustomTextLogin extends StatelessWidget {
  const CustomTextLogin({
    super.key,
    required this.title,
    required this.title2,
    required this.onTap,
  });
  final String title;
  final String title2;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            color: Color(0xff797979),
            fontWeight: FontWeight.w400,
            fontFamily: "Inter",
          ),
        ),
        InkWell(
          onTap: onTap,
          child: Text(
            title2,
            style: TextStyle(
              fontSize: 16,
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w600,
              fontFamily: "Inter",
            ),
          ),
        ),
      ],
    );
  }
}

// سنستخدم StatefulWidget بسيط للتحكم في الحالة
