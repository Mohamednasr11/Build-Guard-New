import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/Profileprovider/view/profile_provider_screen.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/screen/Sign_Up_screen.dart';
import 'package:build_guard/feature/auth/login/presentation/screen/log_In_screen.dart';
import 'package:build_guard/feature/citizenHome/presentation/screen/Maintenance_Tips.dart';
import 'package:build_guard/feature/citizenHome/presentation/screen/citizen_Home.dart';
import 'package:build_guard/feature/governmentHome/presentation/screen/government_Home.dart';
import 'package:build_guard/feature/providerHome/views/screens/provider_home_screen.dart';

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
      return _createRoute(ProviderHomeScreen.providerHome());
    case AppRoute.profileProviderHome:
      // Assuming you have a ProfileProviderScreen defined somewhere
      return _createRoute(ProfileProviderScreen.fromHome());
      case AppRoute.governmentHome:
      // Assuming you have a GovernmentHomeScreen defined somewhere
      return _createRoute(GovernmentHome());
    case AppRoute.maintenanceTips:
    // Assuming you have a GovernmentHomeScreen defined somewhere
      return _createRoute(MaintenanceTips());
    default:
      return _createRoute(
        const Scaffold(body: Center(child: Text('No Route Found'))),
      );
  }
}
