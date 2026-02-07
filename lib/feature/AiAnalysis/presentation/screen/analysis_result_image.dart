import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/body_result_analysis.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AnalysisResultImage extends StatefulWidget {
  final String? capturedImagePath;
  const AnalysisResultImage({super.key, this.capturedImagePath});

  @override
  State<AnalysisResultImage> createState() => _AnalysisResultImageState();
}

class _AnalysisResultImageState extends State<AnalysisResultImage>
    with SingleTickerProviderStateMixin {
  final dataModel = AnalysisResultModel(riskScore: 68);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          scrolledUnderElevation: 0,
          backgroundColor: AppColor.backgroundColor,
          elevation: 0,
          centerTitle: true,
          title: Text("Analysis Result",style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700
          ),),
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: SvgPicture.asset("assets/icon/arrow_back.svg"),
          ),
        ),
        backgroundColor: AppColor.backgroundColor,
        body: Column(
          children: [
            // ثابت في الأعلى
            Expanded(
              // التعديل الجوهري: يسمح للمحتوى المتبقي بالتمدد والتحرك
              child: SingleChildScrollView(
                child: BodyResultAnalysis(
                  imagePath: widget.capturedImagePath,
                  dataModel: dataModel,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
