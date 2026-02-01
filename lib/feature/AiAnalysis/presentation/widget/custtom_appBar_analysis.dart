import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CusttomAppBarAnalysis extends StatelessWidget {
  const CusttomAppBarAnalysis({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              SizedBox(height: 25),
              Text(
                "AI VISION: ACTIVE",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                  color: Color(0xff797979),
                ),
              ),
              SizedBox(height: 8),
              Text(
                "LIGHTING: GOOD (85%)",
                style: TextStyle(
                  color: Color(0xff797979),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {},
              padding: EdgeInsets.zero,
              icon: SvgPicture.asset(
                'assets/icon/flash.svg',
                width: 25,
                height: 25,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
