import 'package:flutter/material.dart';
import 'package:build_guard/feature/citizen_home/presentation/widget/check_now.dart';

class SafetyCard extends StatelessWidget {
  const SafetyCard({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    double cardWidth = screenWidth > 375 ? 343 : screenWidth * 0.9;

    return Center(
      child: Stack(
        alignment: Alignment.topCenter,
        clipBehavior: Clip.none,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 70),
            width: cardWidth,
            height: 198,

            padding: const EdgeInsets.fromLTRB(20, 65, 20, 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // جزء النصوص
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Your Home is Safe',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),

                    const Text(
                      'Last check: 2 days ago. No new\nrisks detected.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                        color: Color(0xFF7C7C7C),
                        height: 1.3,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),

                const CheckNow(),
              ],
            ),
          ),

          Positioned(
            top: 0,
            child: Image.asset(
              'assets/images/saefcart.png',
              height: 145,
              width: 133,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
