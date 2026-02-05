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
