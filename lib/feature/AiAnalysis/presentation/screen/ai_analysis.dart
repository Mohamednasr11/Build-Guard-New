import 'package:flutter/material.dart';

class AiAnalysis extends StatelessWidget {
  const AiAnalysis({super.key, required this.imagePath});
  final String? imagePath;
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('AI Analysis Screen with image path: $imagePath')));
  }
}
