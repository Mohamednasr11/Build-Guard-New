
import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_app_bar.dart';
import 'package:build_guard/feature/auth/login/presentation/widget/custom_Body_LogIn.dart';
import 'package:flutter/material.dart';

class LogInScreen extends StatelessWidget {
  const LogInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 30),
              CustomAppBar(title: "Log In"),
              SizedBox(height: 40),
        
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CustomBodyLogIn(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
