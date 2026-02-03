

import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/Custom_Text_Filed%20.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_title_text_login.dart';
import 'package:flutter/material.dart';

class CustomInputSingUp extends StatelessWidget {
  const CustomInputSingUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTitleTextFiledLogin(
          imagePath: "assets/images/user.png",
          title: "User Name",
        ),
        const SizedBox(height: 12),
        CustomTextFiled(
          hintText: "Enter your user name",
          keyboardType: TextInputType.text,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your user name';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        CustomTitleTextFiledLogin(
          imagePath: "assets/images/Email.png",
          title: "Email Address",
        ),
        const SizedBox(height: 12),
        CustomTextFiled(
          hintText: "Enter your Email Address",
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your email address';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        CustomTitleTextFiledLogin(
          imagePath: "assets/images/lock.png",
          title: "Password",
        ),
        const SizedBox(height: 12),
        CustomTextFiled(
          hintText: "Enter your password",
          keyboardType: TextInputType.visiblePassword,
          isPassword: true,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your password';
            }
            if (value.length < 8) {
              return 'Password must be at least 8 characters';
            }
            return null;
          },
        ),
      ],
    );
  }
}
