import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/screen/analysis_result_image.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/screen/home_ai_analysis.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/screen/progress_image_prossing.dart';
import 'package:build_guard/feature/BookProvider/presentation/screen/BookProvider.dart';
import 'package:build_guard/feature/RequestsProvider/presentation/screen/Requests_Provider.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/screen/Sign_Up_screen.dart';
import 'package:build_guard/feature/auth/login/presentation/screen/log_In_screen.dart';
import 'package:build_guard/feature/citizenHome/presentation/screen/Maintenance_Tips.dart';
import 'package:build_guard/feature/citizenHome/presentation/screen/citizen_Home.dart';

import 'package:build_guard/feature/governmentHome/presentation/screen/government_Home.dart';
import 'package:build_guard/feature/profilecitizen/presentation/screen/Profile_Page_citizen.dart';
import 'package:build_guard/feature/providerPage/presentation/screen/providerHome.dart';

import 'package:build_guard/feature/splash/presentation/screens/onbording_screen.dart';

import 'package:build_guard/feature/splash/presentation/screens/splash.dart';
import 'package:flutter/material.dart';

_createRoute(Widget page) {
  return MaterialPageRoute(builder: (context) => page);
}

Route generatedRoute(settings) {
  switch (settings.name) {
    case AppRoute.SplashScreen:
      return _createRoute(const SplashScreen());
    case AppRoute.onboarding:
      return _createRoute(const OnboardingScreen());
    case AppRoute.signUp:
      return _createRoute(const SignUpScreen());
    case AppRoute.logInScreen:
      // Assuming you have a LoginScreen defined somewhere
      return _createRoute(const LogInScreen());
    case AppRoute.citizenHome:
      // Assuming you have a CitizenHomeScreen defined somewhere
      return _createRoute(CitizenHome());
    case AppRoute.providerHome:
      // Assuming you have a ProviderHomeScreen defined somewhere
      return _createRoute(ProviderScreen());
    case AppRoute.governmentHome:
      // Assuming you have a GovernmentHomeScreen defined somewhere
      return _createRoute(GovernmentHome());
    case AppRoute.requestsProvider:
      // Assuming you have a RequestsCitizenScreen defined somewhere
      return _createRoute(RequestsProvider());
    // case AppRoute.scanPage:
    //   // Assuming you have a ScanPageScreen defined somewhere
    //   return _createRoute( ScanPage(imagePath: "imagePath"));
    case AppRoute.aiAnalysis:
      // Assuming you have a AiAnalysisScreen defined somewhere
      final args = settings.arguments as Map<String, dynamic>;
      return _createRoute(AiAnalysis(imagePath: args['imagePath']));
    case AppRoute.profilePageCitizen:
      // Assuming you have a ProfilePageCitizenScreen defined somewhere
      return _createRoute(const ProfilePageCitizen());
    case AppRoute.bookProvider:
      // Assuming you have a BookProviderScreen defined somewhere
      return _createRoute(const BookProvider());
    case AppRoute.maintenanceTips:
      return _createRoute(MaintenanceTips());
    case AppRoute.progressImageProssing:
      return _createRoute(ProgressImageProcessing());
    case AppRoute.analysisResultImage:
      return _createRoute(AnalysisResultImage());
    default:
      return _createRoute(
        const Scaffold(body: Center(child: Text('No Route Found'))),
      );
  }
}
