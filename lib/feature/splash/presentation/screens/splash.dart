// import 'package:build_guard/core/constant/color_const.dart';
// import 'package:build_guard/core/routes/route.dart';
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   _SplashScreenState createState() => _SplashScreenState();
// }

// // ... الـ Imports كما هي

// class _SplashScreenState extends State<SplashScreen>
//     with TickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _opacityAnimation;
//   late Animation<double> _scaleAnimation;
//   late AnimationController _textController;

//   final List<String> _texts = ["Detect.", "Connect.", "Protect."];
//   int _currentTextIndex = 0;

//   @override
//   void initState() {
//     super.initState();

//     _controller = AnimationController(
//       duration: const Duration(milliseconds: 1500),
//       vsync: this,
//     );

//     _opacityAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

//     _scaleAnimation = Tween<double>(
//       begin: 0.8,
//       end: 1.0,
//     ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

//     _textController = AnimationController(
//       duration: const Duration(milliseconds: 500),
//       vsync: this,
//     );

//     // تشغيل الأنيميشن الأساسي
//     _controller.forward();

//     // تشغيل دورة النصوص والانتقال
//     _runFullSequence();
//   }

//   // دالة منظمة للتحكم في الوقت بالكامل
//   Future<void> _runFullSequence() async {
//     await Future.delayed(const Duration(milliseconds: 1000));

//     for (int i = 0; i < _texts.length; i++) {
//       if (!mounted) return;
//       setState(() => _currentTextIndex = i);
//       await _textController.forward();
//       await Future.delayed(const Duration(seconds: 1));
//       await _textController.reverse();
//     }

//     // الانتقال النهائي بعد انتهاء كل شيء
//     if (mounted) {
//       Navigator.pushReplacementNamed(context, AppRoute.onboarding);
//     }
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     _textController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenSize = MediaQuery.of(context).size;

//     return Scaffold(
//       backgroundColor: AppColors.backgroundColor,
//       body: AnimatedBuilder(
//         animation: Listenable.merge([_controller, _textController]),
//         builder: (context, child) {
//           return Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Opacity(
//                   opacity: _opacityAnimation.value,
//                   child: Transform.scale(
//                     scale: _scaleAnimation.value,
//                     child: _buildIconContent(screenSize.width * 0.70),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Opacity(
//                   opacity: _opacityAnimation.value,
//                   child: const Text(
//                     "Build Guard",
//                     style: TextStyle(
//                       letterSpacing: 0.5,
//                       wordSpacing: 5,
//                       color: Color(0xFF012437),
//                       fontSize: 32,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 // نص المتغير
//                 Opacity(
//                   opacity: _textController.value,
//                   child: Text(
//                     _texts[_currentTextIndex],
//                     style: const TextStyle(
//                       color: Color(0xffF67D0B),
//                       fontSize: 18,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildIconContent(double iconSize) {
//     return Image.asset(
//       "assets/images/app.png",
//       width: iconSize,
//       height: iconSize,
//       fit: BoxFit.contain,
//       errorBuilder: (context, error, stackTrace) =>
//           Icon(Icons.security, size: iconSize, color: Colors.blue),
//     );
//   }
// }

import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/routes/route.dart';
import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<double> _logoOpacity;
  late Animation<double> _logoScale;

  late AnimationController _titleController;
  late Animation<double> _titleOpacity;
  late Animation<Offset> _titleSlide;

  final List<String> _texts = ["Detect.", "Connect.", "Protect."];
  int _currentTextIndex = 0;
  Timer? _textTimer;

  @override
  void initState() {
    super.initState();

    // 1. أنيميشن الأيقونة (ظهور مرن وفخم)
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    _logoScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: Curves.easeOutBack,
      ), // ارتداد احترافي عند النهاية
    );

    // 2. أنيميشن العنوان الرئيسي (يظهر بعد الأيقونة بقليل من الأسفل للأعلى)
    _titleController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _titleOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _titleController, curve: Curves.easeOut));

    _titleSlide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _titleController, curve: Curves.easeOutCubic),
        );

    _runSequence();
  }

  // إدارة تتابع الأنيميشن الزمني بشكل احترافي
  Future<void> _runSequence() async {
    // تشغيل الأيقونة
    _logoController.forward();

    // تأخير بسيط ثم تشغيل اسم التطبيق ليحدث تتابع بصري مريح
    await Future.delayed(const Duration(milliseconds: 400));
    _titleController.forward();

    // الانتظار حتى يستقر الأنيميشن الأساسي ثم بدء عرض الكلمات الثلاثة
    await Future.delayed(const Duration(milliseconds: 1000));
    _startTextCycling();
  }

  void _startTextCycling() {
    _textTimer = Timer.periodic(const Duration(milliseconds: 1600), (timer) {
      if (!mounted) return;
      if (_currentTextIndex < _texts.length - 1) {
        setState(() {
          _currentTextIndex++;
        });
      } else {
        _textTimer?.cancel();
        _navigateToNext();
      }
    });
  }

  void _navigateToNext() async {
    // تأخير أخير بعد الكلمة الثالثة لمنح مظهر مستقر قبل الانتقال
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      Navigator.pushReplacementNamed(context, AppRoute.onboarding);
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _titleController.dispose();
    _textTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // أنيميشن الأيقونة
            AnimatedBuilder(
              animation: _logoController,
              builder: (context, child) {
                return Opacity(
                  opacity: _logoOpacity.value,
                  child: Transform.scale(
                    scale: _logoScale.value,
                    child: _buildIconContent(
                      screenSize.width * 0.55,
                    ), // حجم متناسق ومريح للعين
                  ),
                );
              },
            ),
            const SizedBox(height: 24),

            // أنيميشن اسم التطبيق "Build Guard"
            AnimatedBuilder(
              animation: _titleController,
              builder: (context, child) {
                return Opacity(
                  opacity: _titleOpacity.value,
                  child: FractionalTranslation(
                    translation: _titleSlide.value,
                    child: const Text(
                      "Build Guard",
                      style: TextStyle(
                        letterSpacing: 0.8,
                        wordSpacing: 3,
                        color: Color(0xFF012437),
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),

            // تحويل حركة الكلمات المتغيرة لتكون بأسلوب الـ Transition المنساب (Fade & Slide)
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              switchInCurve: Curves.easeOutQuad,
              switchOutCurve: Curves.easeInQuad,
              transitionBuilder: (Widget child, Animation<double> animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.0, 0.2),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              child: Text(
                _texts[_currentTextIndex],
                key: ValueKey<int>(
                  _currentTextIndex,
                ), // مهم جداً لتتعرف فلاتر على التغيير وتقوم بعمل الأنيميشن
                style: const TextStyle(
                  color: Color(0xffF67D0B),
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconContent(double iconSize) {
    return Image.asset(
      "assets/images/app.png",
      width: iconSize,
      height: iconSize,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) =>
          Icon(Icons.security, size: iconSize, color: Colors.blue),
    );
  }
}
