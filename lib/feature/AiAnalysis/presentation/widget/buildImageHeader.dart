import 'dart:io';

import 'package:flutter/material.dart';

class Buildimageheader extends StatelessWidget {
  const Buildimageheader({super.key, required this.imagePath});
  final String imagePath;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 296,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[200],
      ),
      child: imagePath.isNotEmpty && File(imagePath).existsSync()
          ? Image.file(
              File(imagePath),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
            )
          : _buildPlaceholder(),
    );
  }

  Widget _buildPlaceholder() {
    return Image.asset(
      "assets/images/crack.png",
      fit: BoxFit.cover,
    );
  }
}
