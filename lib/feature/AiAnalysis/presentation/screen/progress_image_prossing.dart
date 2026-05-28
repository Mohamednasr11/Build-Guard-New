import 'package:build_guard/core/di/service_locator.dart';
import 'package:build_guard/feature/AiAnalysis/logic/cubit/ai_analysis_cubit.dart';
import 'package:build_guard/feature/AiAnalysis/logic/cubit/ai_analysis_state.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/screen/analysis_result_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProgressImageProcessing extends StatefulWidget {
  const ProgressImageProcessing({super.key, required this.capturedImagePath});

  final String? capturedImagePath;

  @override
  State<ProgressImageProcessing> createState() =>
      _ProgressImageProcessingState();
}

class _ProgressImageProcessingState extends State<ProgressImageProcessing>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Animation<double>? _scanAnimation;
  Animation<double>? _pulseAnimation;

  String loadingText = "Initializing AI Engine...";

  // رسائل واضحة وبسيطة للقراءة
  final List<String> _loadingMessages = [
    "Uploading captured image...",
    "Analyzing structural patterns...",
    "Detecting potential issues...",
    "Generating detailed report...",
    "Finalizing results...",
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _scanAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller!, curve: Curves.easeInOut));

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.03,
    ).animate(CurvedAnimation(parent: _controller!, curve: Curves.easeInOut));

    _controller!.repeat(reverse: true);

    _startLoadingTexts();
  }

  void _startLoadingTexts() async {
    for (int i = 0; i < _loadingMessages.length; i++) {
      if (!mounted) return;
      await Future.delayed(const Duration(milliseconds: 1800));
      setState(() {
        loadingText = _loadingMessages[i];
      });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null) return const Scaffold();

    return BlocProvider(
      create: (context) =>
          getIt<AiAnalysisCubit>()
            ..analyzeImage(widget.capturedImagePath ?? ""),
      child: BlocListener<AiAnalysisCubit, AiAnalysisState>(
        listener: (context, state) {
          if (state is AiAnalysisSuccess) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                transitionDuration: const Duration(milliseconds: 1200),
                pageBuilder: (context, animation, secondaryAnimation) =>
                    AnalysisResultImage(
                      capturedImagePath: widget.capturedImagePath,
                      analysisResult: state.result,
                    ),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                      return FadeTransition(opacity: animation, child: child);
                    },
              ),
            );
          } else if (state is AiAnalysisFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
                backgroundColor: Colors.red,
              ),
            );
            Navigator.pop(context); // العودة للخلف في حالة الخطأ
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // أنميشن الصورة
                AnimatedBuilder(
                  animation: _controller!,
                  builder: (context, child) {
                    return ScaleTransition(
                      scale: _pulseAnimation!,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          _buildAmbientGlow(),
                          _buildImageFrame(),
                          _buildLaserLine(),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 70),

                // ظهور النص بهدوء (Fade-in / Fade-out)
                SizedBox(
                  height: 40, // مساحة ثابتة للنص لمنع اهتزاز العناصر
                  child: AnimatedSwitcher(
                    duration: const Duration(
                      milliseconds: 800,
                    ), // سرعة اختفاء وظهور النص الجديد
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        },
                    child: Text(
                      loadingText,
                      key: ValueKey<String>(loadingText),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2C3E50), // لون احترافي هادئ
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                _buildProfessionalLoader(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- عناصر التصميم الملتزمة بالديزاين المطلوب ---

  Widget _buildAmbientGlow() => Container(
    width: 250,
    height: 250,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.blue.withValues(alpha: 0.03),
      boxShadow: [
        BoxShadow(
          color: Colors.blue.withValues(alpha: 0.05),
          blurRadius: 60,
          spreadRadius: 20,
        ),
      ],
    ),
  );

  Widget _buildImageFrame() => ClipRRect(
    borderRadius: BorderRadius.circular(30),
    child: Container(
      width: 230,
      height: 230,
      decoration: BoxDecoration(
        color: Colors.grey[50],
        border: Border.all(color: Colors.blue.withValues(alpha: 0.1), width: 1),
      ),
      child: Image.asset("assets/images/image_analysis.png", fit: BoxFit.cover),
    ),
  );

  Widget _buildLaserLine() => Positioned(
    top: _scanAnimation!.value * 230,
    child: Column(
      children: [
        Container(
          width: 250,
          height: 3,
          decoration: BoxDecoration(
            color: Colors.blueAccent,
            boxShadow: [
              BoxShadow(
                color: Colors.blueAccent.withValues(alpha: 0.6),
                blurRadius: 15,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
        // تدرج الضوء تحت الليزر
        Container(
          width: 250,
          height: 30,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.blueAccent.withValues(alpha: 0.2),
                Colors.transparent,
              ],
            ),
          ),
        ),
      ],
    ),
  );

  Widget _buildProfessionalLoader() => SizedBox(
    width: 140,
    child: LinearProgressIndicator(
      minHeight: 3,
      borderRadius: BorderRadius.circular(10),
      backgroundColor: Colors.blue.withValues(alpha: 0.05),
      valueColor: const AlwaysStoppedAnimation<Color>(Colors.blueAccent),
    ),
  );
}
