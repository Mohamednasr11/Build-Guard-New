import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/provider/home/presentation/widget/body_home_provider.dart';
import 'package:build_guard/feature/provider/home/presentation/widget/provider_bottom_navBar.dart';
import 'package:build_guard/feature/provider/Schedule/presentation/screen/schedule.dart';
import 'package:build_guard/feature/provider/project/presentation/screen/project.dart';
import 'package:build_guard/feature/provider/request/presentation/screen/request.dart';

import 'package:build_guard/feature/service_provider_Home/views/screens/service_home_screen.dart';
import 'package:build_guard/feature/service_provider_profile/presentation/screen/profile_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

class HomeProvider extends StatefulWidget {
  const HomeProvider({super.key});

  @override
  State<HomeProvider> createState() => _HomeProviderState();
}

class _HomeProviderState extends State<HomeProvider> {
  int _selectedIndex = 2;
  String? _capturedImagePath;
  bool _isPickerActive = false;

  List<Widget> _getPages() {
    return [
      // 1
      Request(),
      const Schedule(),
      SingleChildScrollView(child: const BodyHomeProvider()),
      Project(),
      const ProfileProvider(),

      // 5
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

        bottomNavigationBar: ProviderBottomNavBar(
          currentIndex: _selectedIndex,
          onItemSelected: _onItemTapped,
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            _onItemTapped(2);
          },

          backgroundColor: _selectedIndex == 2 ? activeColor : inactiveColor,
          // shape: const CircleBorder(),
          child: SvgPicture.asset(
            'assets/icon/Home.svg',
            width: 44,
            height: 44,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      ),
    );
  }
}
