import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/citizenHome/presentation/screen/profile.dart';
import 'package:build_guard/feature/citizenHome/presentation/screen/provider.dart';
import 'package:build_guard/feature/citizenHome/presentation/screen/requests.dart';
import 'package:build_guard/feature/citizenHome/presentation/widget/CitizenBottomNavBar.dart';
import 'package:build_guard/feature/citizenHome/presentation/widget/body_Home_Citizen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CitizenHome extends StatefulWidget {
  const CitizenHome({super.key});

  @override
  State<CitizenHome> createState() => _CitizenHomeState();
}

class _CitizenHomeState extends State<CitizenHome> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
  SingleChildScrollView(child: const BodyHomeCitizen()),
    const ProfileCitizen(),
    RequestsCitizen(),
    const ProviderCitizen(),

    // صفحة 0 (Home)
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
          onPressed: () {},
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
