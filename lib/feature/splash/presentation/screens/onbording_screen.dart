import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/splash/presentation/widgets/Onboarding_Content.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "title": "Instant AI Diagnosis",
      "desc":
          "Scan cracks with your camera. Get instant risk analysis and safety recommendations in seconds.",
      "image": "assets/images/onb1.png",
    },
    {
      "title": "Trusted Expert Network",
      "desc":
          "Connect with certified engineers and top-rated maintenance companies easily.",
      "image": "assets/images/onb2.png",
    },
    {
      "title": "Protect Your Community",
      "desc":
          "Spot a danger outside? Report public infrastructure risks directly to authorities.",
      "image": "assets/images/onb3.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemCount: onboardingData.length,
                itemBuilder: (context, index) {
                  // نمرر الـ key لضمان إعادة تشغيل الأنميشن عند كل صفحة
                  return OnboardingContent(
                    key: ValueKey(index),
                    title: onboardingData[index]['title']!,
                    desc: onboardingData[index]['desc']!,
                    image: onboardingData[index]['image']!,
                    currentIndex: _currentIndex,
                    itemCount: onboardingData.length,
                  );
                },
              ),
            ),

            // منطقة الأزرار (Skip & Next)
            Padding(
              padding: const EdgeInsets.fromLTRB(25, 0, 25, 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoute.homeProvider);
                    }, // Navigate to Login/Signup
                    child: const Text(
                      "Skip",
                      style: TextStyle(
                        color: Color(0xff797979),
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff013958),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 35,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      if (_currentIndex < onboardingData.length - 1) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeInOutQuart,
                        );
                      } else {
                        Navigator.pushNamed(context, AppRoute.signUp);
                      }
                    },
                    child: Text(
                      _currentIndex == onboardingData.length - 1
                          ? "Get Started"
                          : "Next",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
