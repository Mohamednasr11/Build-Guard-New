import 'package:build_guard/core/routes/route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

class CustomGalleryAnalysis extends StatefulWidget {
  final Function(String) onImageSelected;
  final String currentPath;

  const CustomGalleryAnalysis({super.key, required this.onImageSelected, required this.currentPath});

  @override
  State<CustomGalleryAnalysis> createState() => _CustomGalleryAnalysisState();
}

class _CustomGalleryAnalysisState extends State<CustomGalleryAnalysis> {
  bool _isPicking = false;

  Future<void> _pickFromGallery() async {
    if (_isPicking) return;
    _isPicking = true;

    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        widget.onImageSelected(image.path);
      }
    } finally {
      setState(() {
        _isPicking = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: _pickFromGallery,
            icon: SvgPicture.asset("assets/icon/gallery.svg"),
          ),

          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoute.progressImageProssing,
                arguments: widget.currentPath,
              );
            },
            icon: SvgPicture.asset(
              "assets/icon/imageview.svg",
              width: 60,
              height: 60,
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, AppRoute.citizenHome),
            icon: SvgPicture.asset("assets/icon/close.svg"),
          ),
        ],
      ),
    );
  }
}
