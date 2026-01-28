import 'package:flutter/material.dart';

class CustomTextSingUp extends StatelessWidget {
  const CustomTextSingUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: const TextStyle(
            fontSize: 14,
            fontFamily: "Inter",
            fontWeight: FontWeight.w400,
            color: Color(0xFF797979),
          ),
          children: [
            const TextSpan(text: "By signing up, You’re agree with our "),
            TextSpan(
              text: "Terms & Conditions",
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: Color(0xFF121212),
              ),
              // لو حابب تخليها clickable
              // recognizer: TapGestureRecognizer()..onTap = () {},
            ),
            const TextSpan(text: " and "),
            TextSpan(
              text: "Privacy Policy",
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: Color(0xFF121212),
              ),
              // recognizer: TapGestureRecognizer()..onTap = () {},
            ),
          ],
        ),
      ),
    );
  }
}
