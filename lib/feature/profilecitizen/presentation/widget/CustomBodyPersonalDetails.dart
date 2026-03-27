import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_text_filed%20.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_title_text_login.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../../core/storage/secure_storage_service.dart';

class CustomBodyPersonalDetails extends StatefulWidget {
  const CustomBodyPersonalDetails({super.key});

  @override
  State<CustomBodyPersonalDetails> createState() =>
      _CustomBodyPersonalDetailsState();
}

class _CustomBodyPersonalDetailsState extends State<CustomBodyPersonalDetails> {
  String fullName = "Guest";
  String email = "Guest123@gmail.com";

  @override
  initState() {
    super.initState();
    _loadPersonalData();
  }

  Future<void> _loadPersonalData() async {
    final savedFullName = await SecureStorageService.getFullName();
    final savedEmail = await SecureStorageService.getEmail();
    if (mounted) {
      setState(() {
        fullName = savedFullName ?? fullName;
        email = savedEmail ?? email;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 32),
        Center(
          child: Stack(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage("assets/images/person.png"),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.edit, size: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12),
        Text(
          fullName,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(email, style: TextStyle(color: Colors.grey)),
        SizedBox(height: 24),
        CustomTitleTextFiledLogin(title: "Full Name"),
        SizedBox(height: 12),
        CustomTextFiled(
          hintText: "Full Name",
          myColor: AppColors.primaryColor,
          keyboardType: TextInputType.name,
        ),
        SizedBox(height: 16),
        CustomTitleTextFiledLogin(title: "Email Address"),
        SizedBox(height: 12),
        CustomTextFiled(
          hintText: "Email Address",
          keyboardType: TextInputType.emailAddress,
          myColor: AppColors.primaryColor,
        ),
        SizedBox(height: 16),
        CustomTitleTextFiledLogin(title: "Password"),
        SizedBox(height: 12),
        CustomTextFiled(
          hintText: "Password",
          keyboardType: TextInputType.visiblePassword,
          isPassword: true,
          myColor: AppColors.primaryColor,
        ),
      ],
    );
  }
}
