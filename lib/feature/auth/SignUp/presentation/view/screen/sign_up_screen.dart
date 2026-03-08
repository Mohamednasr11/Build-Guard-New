import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_app_bar.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_body_sing_up.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              SizedBox(height: 30),
              SignUpCustomAppBar(title: "Sign Up"),
              SizedBox(height: 40),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: CustomBodySingUp(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
