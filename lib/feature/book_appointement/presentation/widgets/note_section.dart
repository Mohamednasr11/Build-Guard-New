import 'package:build_guard/core/constant/images_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NoteSection extends StatelessWidget {
  const NoteSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xffFFF4E6),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(AppIcons.warning, width: 24, height: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Please note:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff4c4c4c),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'The engineer will arrive within the selected time window. '
                      'You\'ll receive a confirmation and reminder 24 hours before the visit.',
                  style:  TextStyle(
                    fontSize: 13,
                    color: Color(0xff4c4c4c),
                    fontWeight: FontWeight.w400,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
