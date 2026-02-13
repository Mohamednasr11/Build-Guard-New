import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomBodyViewFullReport.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/StatusActionCard.dart';
import 'package:flutter/material.dart';

class ActionDecisionSection extends StatelessWidget {
  final AnalysisResultModel dataModel;

  const ActionDecisionSection({super.key, required this.dataModel});

  @override
  Widget build(BuildContext context) {
    final level = dataModel.level;

    final bool isHighRisk =
        level == RiskLevel.critical || level == RiskLevel.high;

    final bool isLowRisk = level == RiskLevel.veryLow || level == RiskLevel.low;

    final bool isMediumRisk =
        level == RiskLevel.mediumLow || level == RiskLevel.mediumHigh;

    const Color recommendedGreenBg = Color(0xFFE4FFF0);
    const Color warningRedBg = Color(0xFFFFE9E9);
    const Color mediumOrangeBg = Color(0xFFFFF4E6);

    const Color textGreen = Color(0xFF2ECC71);
    const Color textRed = Color(0xFFE90303);
    const Color textOrange = Color(0xFFFFA500);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ---------------- بطاقة DIY Suitable ----------------
          Expanded(
            child: StatusActionCard(
              title: 'Diy Suitable',
              subtitle: isLowRisk
                  ? 'Safe to repair by yourself with basic toools'
                  : (isHighRisk
                        ? 'Not required for this level'
                        : 'This requires professional structural assessment'),
              // subtitle: "Safe to repair by yourself with basic toools",
              // تظهر Close حمراء فقط في الـ High Risk، وفي الباقي Check
              svgPath: isHighRisk
                  ? 'assets/icon/expert_outline.svg'
                  : 'assets/icon/check_circle.svg',
              // اللون: أحمر في الهاي، أخضر في الميديم واللو
              primaryColor: isHighRisk ? textRed : textGreen,
              backgroundColor: isHighRisk ? warningRedBg : recommendedGreenBg,
              isHighlighted: !isHighRisk,
            ),
          ),

          const SizedBox(width: 21),

          // ---------------- بطاقة Expert Consultation ----------------
          Expanded(
            child: StatusActionCard(
              title: isHighRisk ? 'Expert Needed' : 'Expert Consultation',
              subtitle: isMediumRisk
                  ? 'Recommended for peace of mind'
                  : (isHighRisk
                        ? 'Professional assessment required'
                        : 'Not required for this level'),
              // تظهر علامة "صح" في الـ Medium والـ High فقط
              svgPath: isLowRisk
                  ? 'assets/icon/expert_outline.svg' // تظهر Close في اللو لأنها غير مطلوبة
                  : 'assets/icon/check_circle.svg',
              // الألوان: برتقالي للميديم، أخضر للهاي (تصرف صح)، أحمر للو (تحذير من تكلفة غير داعية)
              primaryColor: isMediumRisk
                  ? textOrange
                  : (isHighRisk ? textGreen : textRed),
              backgroundColor: isMediumRisk
                  ? mediumOrangeBg
                  : (isHighRisk ? recommendedGreenBg : warningRedBg),
              isHighlighted: !isLowRisk,
            ),
          ),
        ],
      ),
    );
  }
}
