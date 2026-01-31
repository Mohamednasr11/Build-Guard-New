import 'package:build_guard/core/constant/color_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
        automaticallyImplyLeading: false,
      titleSpacing: 0,
            backgroundColor:  AppColor.backgroundColor,
            scrolledUnderElevation: 0,
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          fontFamily: "Inter",
          color:  Colors.black,
        ),
      ),
      leading: IconButton(
        icon: SvgPicture.asset(
          "assets/icon/arrow_back.svg",
          width: 9.75,
          height: 19.5,
        ),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
    );
  }
}
