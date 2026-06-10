import 'package:flutter/material.dart';

import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';

import 'StatusActionCard.dart';
enum Risk{high,low,medium}

class ActionDecisionSection extends StatelessWidget {
  final AnalysisResultModel dataModel;

  const ActionDecisionSection({
    super.key,
    required this.dataModel,
  });

  @override
  Widget build(BuildContext context) {

    Risk getRiskLevel(double score) {
      if (score >= 70) {
        return Risk.high;
      } else if (score >= 40) {
        return Risk.medium;
      } else {
        return Risk.low;
      }
    }
    final level=getRiskLevel(dataModel.overallScore);

    /// ---------------- Risk States ----------------
    final bool isHighRisk = level == Risk.high;
    final bool isMediumRisk = level == Risk.medium;
    final bool isLowRisk = level == Risk.low;

    /// ---------------- Colors ----------------
    const Color recommendedGreenBg = Color(0xFFE4FFF0);
    const Color warningRedBg = Color(0xFFFFE9E9);
    const Color mediumOrangeBg = Color(0xFFFFF4E6);

    const Color textGreen = Color(0xFF2ECC71);
    const Color textRed = Color(0xFFE90303);
    const Color textOrange = Color(0xFFFFA500);

    /// ---------------- DIY Card Data ----------------
    final String diySubtitle;
    final String diyIcon;
    final Color diyPrimaryColor;
    final Color diyBackgroundColor;
    final bool diyHighlighted;

    if (isLowRisk) {
      diySubtitle =
      'Safe to repair by yourself with basic tools';
      diyIcon = 'assets/icon/check_circle.svg';
      diyPrimaryColor = textGreen;
      diyBackgroundColor = recommendedGreenBg;
      diyHighlighted = true;
    } else if (isMediumRisk) {
      diySubtitle =
      'Possible DIY repair, but professional advice is recommended';
      diyIcon = 'assets/icon/check_circle.svg';
      diyPrimaryColor = textOrange;
      diyBackgroundColor = mediumOrangeBg;
      diyHighlighted = true;
    } else {
      diySubtitle =
      'Not safe for DIY. Professional structural assessment required';
      diyIcon = 'assets/icon/expert_outline.svg';
      diyPrimaryColor = textRed;
      diyBackgroundColor = warningRedBg;
      diyHighlighted = false;
    }

    /// ---------------- Expert Card Data ----------------
    final String expertTitle;
    final String expertSubtitle;
    final String expertIcon;
    final Color expertPrimaryColor;
    final Color expertBackgroundColor;
    final bool expertHighlighted;

    if (isLowRisk) {
      expertTitle = 'Expert Consultation';
      expertSubtitle =
      'Not required for this level';
      expertIcon = 'assets/icon/expert_outline.svg';
      expertPrimaryColor = textRed;
      expertBackgroundColor = warningRedBg;
      expertHighlighted = false;
    } else if (isMediumRisk) {
      expertTitle = 'Expert Consultation';
      expertSubtitle =
      'Recommended for additional safety and peace of mind';
      expertIcon = 'assets/icon/check_circle.svg';
      expertPrimaryColor = textOrange;
      expertBackgroundColor = mediumOrangeBg;
      expertHighlighted = true;
    } else {
      expertTitle = 'Expert Needed';
      expertSubtitle =
      'Professional assessment is required immediately';
      expertIcon = 'assets/icon/check_circle.svg';
      expertPrimaryColor = textGreen;
      expertBackgroundColor = recommendedGreenBg;
      expertHighlighted = true;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          /// ---------------- DIY Suitable Card ----------------
          Expanded(
            child: StatusActionCard(
              title: 'DIY Suitable',
              subtitle: diySubtitle,
              svgPath: diyIcon,
              primaryColor: diyPrimaryColor,
              backgroundColor: diyBackgroundColor,
              isHighlighted: diyHighlighted,
            ),
          ),

          const SizedBox(width: 21),

          /// ---------------- Expert Consultation Card ----------------
          Expanded(
            child: StatusActionCard(
              title: expertTitle,
              subtitle: expertSubtitle,
              svgPath: expertIcon,
              primaryColor: expertPrimaryColor,
              backgroundColor: expertBackgroundColor,
              isHighlighted: expertHighlighted,
            ),
          ),
        ],
      ),
    );
  }
}