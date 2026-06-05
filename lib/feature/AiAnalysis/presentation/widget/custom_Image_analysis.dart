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
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: imagePath.isNotEmpty && File(imagePath).existsSync()
            ? Image.file(
                File(imagePath),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
              )
            : _buildPlaceholder(),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Image.asset(
      "assets/images/crack.png",
      fit: BoxFit.cover,
    );
  }
}
