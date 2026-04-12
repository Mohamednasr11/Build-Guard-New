import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/screen/home_ai_analysis.dart';

import 'package:build_guard/feature/BookProvider/presentation/view/screen/bookin_provider.dart';
import 'package:build_guard/feature/citizen_home/presentation/widget/citizen_bottom_navBar.dart';
import 'package:build_guard/feature/citizen_home/presentation/widget/body_home_citizen.dart';
import 'package:build_guard/feature/citizen_profile/presentation/screen/Profile_Page_citizen.dart';

import 'package:build_guard/feature/service_provider_Home/views/screens/service_home_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

class CitizenHome extends StatefulWidget {
  const CitizenHome({super.key});

  @override
  State<CitizenHome> createState() => _CitizenHomeState();
}

class _CitizenHomeState extends State<CitizenHome> {
  int _selectedIndex = 0;
  String? _capturedImagePath;
  bool _isPickerActive = false;

  List<Widget> _getPages() {
    return [
      SingleChildScrollView(child: const BodyHomeCitizen()), // 0
      const ProviderHomeScreen(), // 1
      AiAnalysis(
        key: ValueKey(_capturedImagePath),
        imagePath: _capturedImagePath ?? "",
      ), // 2 (حجزناه للكاميرا)
      const MyBooKingProvider(), // 3,
      const ProfilePageCitizen(), // 4
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color activeColor = Color(0xFFF57C00);
    const Color inactiveColor = Color(0xFF013958);

    return SafeArea(
      child: Scaffold(
        extendBody: true,
        backgroundColor: AppColors.backgroundColor,

        body: IndexedStack(index: _selectedIndex, children: _getPages()),

        bottomNavigationBar: CitizenBottomNavBar(
          currentIndex: _selectedIndex,
          onItemSelected: _onItemTapped,
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            _onItemTapped(2);
            _openCamera();
          },

          backgroundColor: _selectedIndex == 2 ? activeColor : inactiveColor,
          shape: const CircleBorder(),
          child: SvgPicture.asset(
            'assets/icon/cammra.svg',
            width: 44,
            height: 44,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      ),
    );
  }

  Future<void> _openCamera() async {
    if (_isPickerActive) return;

    _isPickerActive = true;

    try {
      final ImagePicker picker = ImagePicker();
      final XFile? photo = await picker.pickImage(source: ImageSource.camera);

      if (photo != null && mounted) {
        setState(() {
          _capturedImagePath = photo.path;
          _selectedIndex = 2;
        });
      }
    } finally {
      _isPickerActive = false;
    }
  }
}
