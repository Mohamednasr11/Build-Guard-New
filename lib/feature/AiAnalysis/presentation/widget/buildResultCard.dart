import 'package:build_guard/core/extensions/color_ai.dart';
import 'package:flutter/material.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomInfoRow.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/GaugePainter.dart';
import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';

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
      duration: const Duration(seconds: 1),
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
    return AnimatedBuilder(
      animation: _scoreAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: const Offset(0, -35),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .06),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 155,
                  height: 80.6,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return AnimatedBuilder(
                        animation: _scoreAnimation,
                        builder: (context, child) {
                          return CustomPaint(
                            size: Size(
                              constraints.maxWidth,
                              constraints.maxHeight,
                            ),
                            painter: CustomGaugePainter(
                              score: _scoreAnimation.value,
                              needleColor: widget.dataModel.colorHex.toColor(),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: 8),

                // 2. نص حالة الخطورة مع تأثير Fade بسيط
                Opacity(
                  opacity: _controller.value,
                  child: Text(
                    widget.dataModel.overallLabel,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: widget.dataModel.colorHex.toColor(),
                    
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                CustomInfoRow(
                  svgPath: "assets/icon/Risk.svg",
                  title: "Risk Level",
                  value: "${_scoreAnimation.value.toStringAsFixed(0)}/100",
                  iconColor: widget.dataModel.colorHex.toColor(),
                  titleColor: widget.dataModel.colorHex.toColor(),
                  valueColor: widget.dataModel.colorHex.toColor(),
                ),

                const Divider(height: 24, thickness: 0.8),

                CustomInfoRow(
                  svgPath: "assets/icon/Defect.svg",
                  title: "Issues Found",
                  value: widget.dataModel.totalDefects.toString(),
                  iconColor: const Color(0xff797979),
                ),

                CustomInfoRow(
                  svgPath: "assets/icon/Covarge.svg",
                  title: "Total Locations",
                  value: widget.dataModel.defects.length.toString(),
                  iconColor: const Color(0xff797979),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
