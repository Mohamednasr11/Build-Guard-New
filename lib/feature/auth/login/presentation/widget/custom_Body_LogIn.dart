import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_Bottom.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_text_login.dart';
import 'package:build_guard/feature/auth/login/presentation/widget/custom_Bottom_Login_media.dart';
import 'package:build_guard/feature/auth/login/presentation/widget/custom_Input_login.dart';
import 'package:build_guard/feature/auth/login/presentation/widget/custom_row_login.dart';
import 'package:flutter/material.dart';

class CustomBodyLogIn extends StatelessWidget {
CustomBodyLogIn({super.key});
final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
        CustomInputLogin(),
        SizedBox(height: 12),
        CustomRowLogin(
          onRememberMeChanged: () {
            // Handle forgot password action
          },
        ),
        SizedBox(height: 24),
        CustomBottom(
          title: "Log In",
          onTap: () {
            if (_formKey.currentState!.validate()) {
            //Navigator.pushNamed(context, AppRoute.citizenHome);
            }
          },
        ),
        SizedBox(height: 24),

        Row(
          children: [
            Expanded(child: Divider(color: AppColors.greyColor, thickness: 1)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                "Or",
                style: TextStyle(color: AppColors.greyColor, fontSize: 16),
              ),
            ),
            Expanded(child: Divider(color: AppColors.greyColor, thickness: 1)),
          ],
        ),

        SizedBox(height: 24),
        CustomBottomLoginMedia(
          title: "Continue with Google",
          imagePath: "assets/images/Google.png",
          onTap: () {
            // Handle Google login action
          },
        ),
        SizedBox(height: 16),
        CustomBottomLoginMedia(
          title: "Continue with Facebook",
          imagePath: "assets/images/facebook.png",
          onTap: () {
            // Handle Facebook login action
          },
        ),
        SizedBox(height: 16),
        CustomBottomLoginMedia(
          title: "Continue with Apple",
          imagePath: "assets/images/apple.png",
          onTap: () {
            // Handle Apple login action
          },
        ),
        SizedBox(height: 109),
        CustomTextLogin(
          title: "Don't have an account? ",
          title2: "Sign up",
          onTap: () {
          
            Navigator.pushNamed(context, AppRoute.signUp);
          },
        ),
        SizedBox(height: 24),
      ],)
    );
  }
}
