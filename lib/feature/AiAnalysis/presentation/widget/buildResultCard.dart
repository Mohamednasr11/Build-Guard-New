import 'package:build_guard/core/extensions/color_ai.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/GaugePainter.dart';
import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';
import '../../../../core/constant/images_const.dart';

class BuildResultCard extends StatefulWidget {
  final AnalysisResultModel dataModel;

  const BuildResultCard({super.key, required this.dataModel});

  @override
  State<BuildResultCard> createState() => _BuildResultCardState();
}

class _BuildResultCardState extends State<BuildResultCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scoreAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _scoreAnimation =
        Tween<double>(
          begin: 0,
          end: widget.dataModel.overallScore.toDouble(),
        ).animate(
          CurvedAnimation(parent: _controller, curve: Curves.fastOutSlowIn),
        );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color mainColor = widget.dataModel.colorHex.toColor();
    final String riskIcon = _getRiskIcon(widget.dataModel.overallLabel);

    return AnimatedBuilder(
      animation: _scoreAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: const Offset(0, -35),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 14.w),
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 36.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .08),
                  blurRadius: 4,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 1. العداد (Gauge)
                SizedBox(
                  width: 155,
                  height: 90,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return CustomPaint(
                        size: Size(constraints.maxWidth, constraints.maxHeight),
                        painter: CustomGaugePainter(
                          score: _scoreAnimation.value,
                          needleColor: const Color(0xFF1A1A1A),
                        ),
                      );
                    },
                  ),
                ),

                // 2. Risk Title
                Text(
                  "${widget.dataModel.overallLabel} Risk",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: mainColor,
                  ),
                ),

                const SizedBox(height: 16),

                // 3. Risk Level Bar (320x32 approx)
                Container(
                  width: double.infinity,
                  height: 36,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: mainColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        riskIcon,
                        width: 18,
                        height: 18,
                        colorFilter: ColorFilter.mode(
                          mainColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "Risk Level",
                        style: TextStyle(
                          color: mainColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "${_scoreAnimation.value.toStringAsFixed(0)} /100",
                        style: TextStyle(
                          color: mainColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // 4. Row of two containers (155x32)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSmallContainer(
                      "Issues Found",
                      widget.dataModel.totalDefects.toString(),
                    ),
                    _buildSmallContainer(
                      "Total Locations",
                      widget.dataModel.defects.length.toString(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSmallContainer(String title, String value) {
    return Container(
      width: 155,
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF4D4D4D).withValues(alpha: .1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFF3F3F3), width: 1),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF4D4D4D),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF1A1A1A),
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  String _getRiskIcon(String label) {
    if (label.toLowerCase().contains('low')) return AppIcons.lowRisk;
    if (label.toLowerCase().contains('medium')) return AppIcons.mediumRisk;
    return AppIcons.highRisk;
  }
}
