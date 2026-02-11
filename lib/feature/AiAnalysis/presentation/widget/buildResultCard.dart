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
            margin: const EdgeInsets.symmetric(horizontal: 14),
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
                SizedBox(
                  width: 155, // العرض الثابت المطلوب
                  height: 80.6, // الارتفاع الثابت المطلوب
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return AnimatedBuilder(
                        animation: _scoreAnimation,
                        builder: (context, child) {
                          return CustomPaint(
                            // استخدام constraints لضمان التجاوب إذا تغير الحجم الأب
                            size: Size(
                              constraints.maxWidth,
                              constraints.maxHeight,
                            ),
                            painter: CustomGaugePainter(
                              score: _scoreAnimation.value,
                              needleColor: widget.dataModel.color,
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
                    widget.dataModel.label,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: widget.dataModel.color,
                    
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // 3. تفاصيل التحليل (Custom Info Rows)
                CustomInfoRow(
                  svgPath: "assets/icon/Risk.svg",
                  title: "Risk Score",
                  value: "${_scoreAnimation.value.toInt()}",
                  iconColor: widget.dataModel.color,
                  titleColor: widget.dataModel.color, // لون العنوان
                  valueColor: widget.dataModel.color, // لون القيمة (الرقم)
                ),

                const Divider(height: 24, thickness: 0.8),

                const CustomInfoRow(
                  svgPath: "assets/icon/Defect.svg",
                  title: "Total Defects",
                  value: "3",
                  iconColor: Color(0xff797979),
                ),

                const CustomInfoRow(
                  svgPath: "assets/icon/Covarge.svg",
                  title: "Coverage",
                  value: "89%",
                  iconColor: Color(0xff797979),
                ),

                const CustomInfoRow(
                  svgPath: "assets/icon/Convedence.svg",
                  title: "Avg. Confidence",
                  value: "89%",
                  iconColor: Color(0xff797979),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
