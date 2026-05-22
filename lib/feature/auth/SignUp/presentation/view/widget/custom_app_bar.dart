import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SignUpCustomAppBar extends StatelessWidget {
  const SignUpCustomAppBar({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      toolbarHeight: 120,
      backgroundColor: Color(0xffE0E0E0),
      scrolledUnderElevation: 0,
      elevation: 0,
      centerTitle: true,
      title: Text(
        title,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          fontFamily: "Inter",
          color: Color(0xFF121212),
        ),
      ),
      leading: IconButton(
        icon: SvgPicture.asset(
          "assets/icon/arrow_back.svg",
          width: 24,
          height: 24,
        ),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),
    );
  }
}