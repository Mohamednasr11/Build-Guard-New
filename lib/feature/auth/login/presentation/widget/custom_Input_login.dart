// custom_input_login.dart
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_title_text_login.dart';
import 'package:flutter/material.dart';

import '../../../SignUp/presentation/view/widget/Custom_Text_Filed .dart';

class CustomInputLogin extends StatelessWidget {
  const CustomInputLogin({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTitleTextFiledLogin(
          controller: emailController,
          imagePath: "assets/images/Email.png",
          title: "Email Address",
        ),
        const SizedBox(height: 12),
        CustomTextFiled(
          controller: emailController,
          hintText: "Enter your email address",
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your email address';
            }
            if (!value.contains('@') || !value.contains('.')) {
              return 'Please enter a valid email address';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        CustomTitleTextFiledLogin(
          controller: passwordController,
          imagePath: "assets/images/lock.png",
          title: "Password",
        ),
        const SizedBox(height: 12),
        CustomTextFiled(
          controller: passwordController,
          hintText: "Enter your password",
          keyboardType: TextInputType.visiblePassword,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your password';
            }
            if (value.length < 6) {
              return 'Password must be at least 6 characters';
            }
            return null;
          },
          suffixIcon: Icons.visibility,
          isPassword: true,
        ),
      ],
    );
  }
}