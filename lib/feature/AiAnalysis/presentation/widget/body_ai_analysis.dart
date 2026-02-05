import 'package:build_guard/feature/AiAnalysis/presentation/widget/custom_gallery_analysis.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/custtom_appBar_analysis.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/custom_Image_analysis.dart';
import 'package:flutter/material.dart';

class BodyAiAnalysis extends StatefulWidget {
  const BodyAiAnalysis({super.key, required this.imagePath1});

  final String imagePath1;

  @override
  State<BodyAiAnalysis> createState() => _BodyAiAnalysisState();
}

class _BodyAiAnalysisState extends State<BodyAiAnalysis> {
  late String displayImagePath;

  @override
  void initState() {
    super.initState();
    displayImagePath = widget.imagePath1;
  }

  @override
  void didUpdateWidget(covariant BodyAiAnalysis oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.imagePath1 != oldWidget.imagePath1) {
      setState(() {
        displayImagePath = widget.imagePath1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CusttomAppBarAnalysis(),
        const SizedBox(height: 14),
        const Text(
          "Align the crack within the orange frame",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: Color(0xff121212),
          ),
        ),
        const SizedBox(height: 10),

        CustomImageAnalysis(imagePath: displayImagePath),

        const SizedBox(height: 44),

        // CustomGalleryAnalysis(
        //   onImageSelected: (newGalleryPath) {
        //     setState(() {
        //       displayImagePath = newGalleryPath;
        //     });
        //   },
        // ),
        CustomGalleryAnalysis(
          currentPath: displayImagePath, // باصي المسار المتغير هنا
          onImageSelected: (newGalleryPath) {
            setState(() {
              displayImagePath = newGalleryPath;
            });
          },
        ),

        const SizedBox(height: 30),
      ],
    );
  }
}
