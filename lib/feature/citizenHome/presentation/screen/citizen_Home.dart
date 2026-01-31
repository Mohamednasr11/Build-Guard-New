import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/screen/ai_analysis.dart';
import 'package:build_guard/feature/Profileprovider/presentation/screen/Profile_Page_provider.dart';
import 'package:build_guard/feature/RequestsProvider/presentation/screen/Requests_Provider.dart';

import 'package:build_guard/feature/citizenHome/presentation/widget/citizen_bottom_navBar.dart';
import 'package:build_guard/feature/citizenHome/presentation/widget/body_home_citizen.dart';
import 'package:build_guard/feature/providerPage/presentation/screen/providerHome.dart';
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
  final List<Widget> _pages = [
    SingleChildScrollView(child: const BodyHomeCitizen()),
    const ProfileProvider(),
    const RequestsProvider(),
    const ProviderScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBody: true,
        backgroundColor: AppColor.backgroundColor,

        body: IndexedStack(index: _selectedIndex, children: _pages),

        bottomNavigationBar: CitizenBottomNavBar(
          currentIndex: _selectedIndex,
          onItemSelected: _onItemTapped,
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final ImagePicker picker = ImagePicker();

            final XFile? photo = await picker.pickImage(
              source: ImageSource.camera,
            );

            if (photo != null) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AiAnalysis(imagePath: photo.path),
                ),
              );
            }
          },
          backgroundColor: const Color(0xFF013958),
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
}
