
import 'package:build_guard/core/constant/color_const.dart';
import 'package:flutter/material.dart';

class OnboardingContent extends StatefulWidget {
  final String title;
  final String desc;
  final String image;
  final int currentIndex;
  final int itemCount;

  const OnboardingContent({
    super.key,
    required this.title,
    required this.desc,
    required this.image,
    required this.currentIndex,
    required this.itemCount,
  });

  @override
  State<OnboardingContent> createState() => _OnboardingContentState();
}

class _OnboardingContentState extends State<OnboardingContent>
    with SingleTickerProviderStateMixin {
  // نستخدم late مع التأكد من تعريفهم في initState
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // 1. تعريف الكنترولر أولاً
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000), // وقت مثالي واحترافي
    );

    // 2. تعريف المنحنى (Curve)
    final CurvedAnimation curve = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutQuart,
    );

    // 3. تعريف قيم الأنميشن (يبدأون معاً وينتهون معاً)
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(curve);

    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(curve);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(curve);

    // 4. بدء الأنميشن فوراً
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SingleChildScrollView(
      // لتجنب أي Overflow في الشاشات الصغيرة
      child:  SafeArea(
        child: Column(
          children: [
            SizedBox(height: size.height * 0.04 < 32 ? 32 : size.height * 0.04),

            // أنميشن الصورة
            FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Container(
                    width: double.infinity,
                    height: size.height * 0.45,
                    margin: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 25,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.asset(widget.image, fit: BoxFit.cover),
                    ),
                  ),
                ),
              ),
            ),
        
            const SizedBox(height: 20),
        
            // أنميشن النصوص
            FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        widget.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: Color(0xff121212),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        widget.desc,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Color(0xFF797979),
                          height: 1.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        
            const SizedBox(height: 30),
        
            // أنميشن النقاط (Dots)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.itemCount,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: widget.currentIndex == index ? 25 : 8,
                  decoration: BoxDecoration(
                    color: widget.currentIndex == index
                        ?  AppColors.primaryColor
                        :  AppColors.primaryColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
