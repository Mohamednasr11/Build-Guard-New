import 'dart:io'; // مهم جداً عشان نستخدم File
import 'package:flutter/material.dart';

class CustomImageAnalysis extends StatelessWidget {
  final String imagePath; // استقبال المسار هنا

  const CustomImageAnalysis({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 441,
      height: 441,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
        image: imagePath.isNotEmpty
            ? DecorationImage(
                image: FileImage(File(imagePath)),
                fit: BoxFit.cover,
              )
            : const DecorationImage(
                image: AssetImage("assets/images/crack.png"),
                fit: BoxFit.cover,
              ),
      ),
    );
  }
}
