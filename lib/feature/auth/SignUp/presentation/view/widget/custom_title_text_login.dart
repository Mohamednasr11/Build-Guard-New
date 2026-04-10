import 'package:flutter/material.dart';

class CustomTitleTextFiledLogin extends StatelessWidget {
  const CustomTitleTextFiledLogin({
    super.key,
    this.imagePath,
    this.controller,
    required this.title,
  });
  final String? imagePath;
  final String title;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (imagePath != null) SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            fontFamily: "Inter",
            color: Color(0xFF121212),
          ),
        ),
      ],
    );
  }
}
