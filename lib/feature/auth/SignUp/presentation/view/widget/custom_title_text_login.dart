import 'package:flutter/material.dart';

class CustomTitleTextFiledLogin extends StatelessWidget {
  const CustomTitleTextFiledLogin({
    super.key,
    required this.imagePath,
    required this.title,
  });
  final String imagePath;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image(image: AssetImage(imagePath), width: 24, height: 24),
        SizedBox(width: 8),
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
