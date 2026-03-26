import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/Custom_Text_Filed%20.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_title_text_login.dart';
import 'package:flutter/material.dart';

class CustomInputSingUp extends StatelessWidget {
  final TextEditingController userNameController;
 final TextEditingController fullNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const CustomInputSingUp({
    super.key,
    required this.userNameController,
    required this.fullNameController,
    required this.emailController,
    required this.passwordController,
  });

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
          controller: userNameController,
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
          imagePath: "assets/images/user.png",
          title: "Full Name",
        ),
        const SizedBox(height: 12),
        CustomTextFiled(
          controller: fullNameController,
          hintText: "Enter your full name",
          keyboardType: TextInputType.name,
          validator: (value) {
            if (value == null || value.isEmpty) return 'Please enter your full name';
            if (value.length < 3) return 'Minimum 3 characters';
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
          controller: emailController,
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
          controller: passwordController,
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
