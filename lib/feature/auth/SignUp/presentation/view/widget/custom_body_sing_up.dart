import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/Custom_Input_SingUp.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_Bottom.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_InputRole_Selection.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_text_ingUp.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_text_login.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_title_text_login.dart';


import 'package:flutter/material.dart';

class CustomBodySingUp extends StatefulWidget {
  const CustomBodySingUp({super.key});

  @override
  State<CustomBodySingUp> createState() => _CustomBodySingUpState();
}

class _CustomBodySingUpState extends State<CustomBodySingUp> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? selectedRole;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          CustomInputSingUp(),
          SizedBox(height: 24),
          CustomTitleTextFiledLogin(
            imagePath: "assets/images/selectRole.png",
            title: "Select your role",
          ),
          SizedBox(height: 5),

          CustomInputRoleSelection(
            onSaved: (value) {
              selectedRole = value;
            },
          ),
          SizedBox(height: 24),
          CustomTextSingUp(),
          SizedBox(height: 16),
          CustomBottom(
            title: "Sign up",
            onTap: () {
              if (_formKey.currentState!.validate()) {
                _formKey.currentState!.save();
                _navigateByRole(context, selectedRole);
              }
            },
          ),
          SizedBox(height: 80),
          CustomTextLogin(
            title: "You have an account? ",
            title2: "Log in",

            onTap: () {
              Navigator.pushNamed(context, AppRoute.logInScreen);
            },
          ),
          SizedBox(height: 24),
        ],
      ),
    );
  }
}

void _navigateByRole(BuildContext context, String? selectedRole) {
  if (selectedRole == null) return;

  switch (selectedRole) {
    case 'Citizen':
      Navigator.pushReplacementNamed(context, AppRoute.citizenHome);
      break;

    case 'Service Provider':
      Navigator.pushReplacementNamed(context, AppRoute.providerHomeScreen);
      break;

    case 'Government Entity':
      Navigator.pushReplacementNamed(context, AppRoute.governmentHome);
      break;

    default:
      return;
  }
}
