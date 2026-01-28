
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/Custom_Text_Filed%20.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_title_text_login.dart';
import 'package:flutter/material.dart';

class CustomInputLogin extends StatelessWidget {
  const CustomInputLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTitleTextFiledLogin(
          imagePath: "assets/images/Email.png",
          title: "Email Address",
        ),
        SizedBox(height: 12),
        CustomTextFiled(
          // controller: passwordController,
          hintText: "Enter your Email Address",
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your email address';
            }
            return null;
          },
        ),
        SizedBox(height: 16),
        CustomTitleTextFiledLogin(
          imagePath: "assets/images/lock.png",
          title: "Password",
        ),
        SizedBox(height: 12),
        CustomTextFiled(
          // controller: passwordController,
          hintText: "Enter your password",
          keyboardType: TextInputType.visiblePassword,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your password';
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
