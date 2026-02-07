import 'package:flutter/material.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomInfoRow.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/GaugePainter.dart';
import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';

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
    // إعداد الأنميشن ليتم تنفيذه داخل الكارت بشكل مستقل
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _scoreAnimation =
        Tween<double>(
          begin: 0,
          end: widget.dataModel.riskScore.toDouble(),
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
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 1. الجزء الخاص بالعداد (Custom Gauge)
                SizedBox(
                  height: 130,
                  width: 240,
                  child: CustomPaint(
                    painter: CustomGaugePainter(
                      score: _scoreAnimation.value,
                      needleColor: widget.dataModel.color,
                    ),
                  ),
                ),

                // 2. نص حالة الخطورة مع تأثير Fade بسيط
                Opacity(
                  opacity: _controller.value,
                  child: Text(
                    widget.dataModel.label,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: widget.dataModel.color,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // 3. تفاصيل التحليل (Custom Info Rows)
                CustomInfoRow(
                  icon: Icons.analytics_outlined,
                  title: "Risk Score",
                  value: "${_scoreAnimation.value.toInt()}",
                  iconColor: widget.dataModel.color,
                ),

                const Divider(height: 24, thickness: 0.8),

                const CustomInfoRow(
                  icon: Icons.bug_report_outlined,
                  title: "Total Defects",
                  value: "3",
                  iconColor: Colors.blueGrey,
                ),

                const CustomInfoRow(
                  icon: Icons.track_changes_outlined,
                  title: "AI Confidence",
                  value: "89%",
                  iconColor: Colors.blueGrey,
                ),

                const CustomInfoRow(
                  icon: Icons.track_changes_outlined,
                  title: "AI Confidence",
                  value: "89%",
                  iconColor: Colors.blueGrey,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
