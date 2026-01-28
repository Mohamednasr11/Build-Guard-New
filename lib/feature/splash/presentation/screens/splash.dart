

import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/routes/route.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

// ... الـ Imports كما هي

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<double> _scaleAnimation;
  late AnimationController _textController;
  
  final List<String> _texts = ["Detect.", "Connect.", "Protect."];
  int _currentTextIndex = 0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _textController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    // تشغيل الأنيميشن الأساسي
    _controller.forward();

    // تشغيل دورة النصوص والانتقال
    _runFullSequence();
  }

  // دالة منظمة للتحكم في الوقت بالكامل
  Future<void> _runFullSequence() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    
    for (int i = 0; i < _texts.length; i++) {
      if (!mounted) return;
      setState(() => _currentTextIndex = i);
      await _textController.forward();
      await Future.delayed(const Duration(seconds: 1));
      await _textController.reverse();
    }

    // الانتقال النهائي بعد انتهاء كل شيء
    if (mounted) {
      Navigator.pushReplacementNamed(context, AppRoute.onboarding);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    
    // استخدام AnimatedBuilder لضمان تحديث الشاشة مع كل فريم أنيميشن
    return Scaffold(
      backgroundColor:  AppColor.backgroundColor,
      body: AnimatedBuilder(
        animation: Listenable.merge([_controller, _textController]),
        builder: (context, child) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Opacity(
                  opacity: _opacityAnimation.value,
                  child: Transform.scale(
                    scale: _scaleAnimation.value,
                    child: _buildIconContent(screenSize.width * 0.70),
                  ),
                ),
                const SizedBox(height: 20),
                Opacity(
                  opacity: _opacityAnimation.value,
                  child: const Text(
                    "Build Guard",
                    style: TextStyle(
                      letterSpacing: 0.5,
                      wordSpacing: 5,
                      color: Color(0xFF012437),
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      
                    ),
                    
                  ),
                ),
                const SizedBox(height: 10),
                // نص المتغير
                Opacity(
                  opacity: _textController.value,
                  child: Text(
                    _texts[_currentTextIndex],
                    style: const TextStyle(
                      color: Color(0xffF67D0B),
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildIconContent(double iconSize) {
    // تأكد من صحة المسار ووجود المكتبة
    return SvgPicture.asset(
      "assets/icon/IconApp.svg",
      width: iconSize,
      height: iconSize,
      // إذا كان هناك خطأ في الـ SVG سيظهر الـ placeholder
      placeholderBuilder: (context) => Icon(Icons.security, size: iconSize),
    );
  }

}



