import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/screen/analysis_result_image.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/screen/home_ai_analysis.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/screen/progress_image_prossing.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/screen/view_full_report_solution.dart';
import 'package:build_guard/feature/BookProvider/presentation/view/screen/bookin_provider.dart';
import 'package:build_guard/feature/ChatProvider/models/chat_arguments.dart';
import 'package:build_guard/feature/ChatProvider/presentation/screens/chat_list_screen.dart';
import 'package:build_guard/feature/ChatProvider/presentation/screens/chat_screen.dart';
import 'package:build_guard/feature/ChatProvider/presentation/screens/location_picker_screen.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/camera_widget_setup.dart';

import 'package:build_guard/feature/government/presentation/screen/government_Home.dart';
import 'package:build_guard/feature/provider/Schedule/presentation/screen/schedule.dart';
import 'package:build_guard/feature/provider/SubscriptionStatus/presentation/screen/CheckoutScreen.dart';
import 'package:build_guard/feature/provider/SubscriptionStatus/presentation/screen/SubscriptionPlansScreen.dart';
import 'package:build_guard/feature/provider/SubscriptionStatus/presentation/screen/SuccessScreen.dart';

import 'package:build_guard/feature/provider/home/presentation/screen/home_provider.dart';
import 'package:build_guard/feature/provider/home/presentation/widget/body_home_provider.dart';
import 'package:build_guard/feature/provider/project/presentation/screen/inspaction.dart';
import 'package:build_guard/feature/provider/project/presentation/screen/project.dart';
import 'package:build_guard/feature/provider/provider_profile/presentation/screen/edit_screen.dart';
import 'package:build_guard/feature/provider/provider_profile/presentation/screen/add_provider_screen.dart';
import 'package:build_guard/feature/provider/request/presentation/screen/request.dart';
import 'package:build_guard/feature/service_provider_profile/presentation/screen/profile_service_screen.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/screen/sign_up_screen.dart';
import 'package:build_guard/feature/auth/login/presentation/screen/log_In_screen.dart';
import 'package:build_guard/feature/book_appointement/presentation/pages/book_appointment_page.dart';
import 'package:build_guard/feature/citizen_home/presentation/screen/Maintenance_Tips.dart';
import 'package:build_guard/feature/citizen_home/presentation/screen/citizen_Home.dart';
import 'package:build_guard/feature/citizen_profile/presentation/screen/Personal_details.dart';
import 'package:build_guard/feature/citizen_profile/presentation/screen/SettingsScreen.dart';
import 'package:build_guard/feature/citizen_profile/presentation/screen/notifications_screen.dart';
import 'package:build_guard/feature/service_provider_Home/models/service.dart';
import 'package:build_guard/feature/service_provider_Home/views/screens/service_home_screen.dart';
import 'package:build_guard/feature/reports/presentation/screen/report_screen.dart';
import 'package:build_guard/feature/solution_problem/presentation/screen/diy_Repair_Steps.dart';
import 'package:build_guard/feature/splash/presentation/screens/onbording_screen.dart';
import 'package:build_guard/feature/splash/presentation/screens/splash.dart';
import 'package:flutter/material.dart';

import '../../feature/citizen_profile/presentation/cubit/profile_cubit.dart';

_createRoute(Widget page) {
  return MaterialPageRoute(builder: (context) => page);
}

Route generatedRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoute.splashScreen:
      return _createRoute(const SplashScreen());
    case AppRoute.editProviderProfile:
      return _createRoute(const EditProviderScreen());
    case AppRoute.addProviderScreen:
      return _createRoute(const AddProviderScreen());
    case AppRoute.onboarding:
      return _createRoute(const OnboardingScreen());
    case AppRoute.signUp:
      return _createRoute(const SignUpScreen());
    case AppRoute.logInScreen:
      return _createRoute(const LogInScreen());
    case AppRoute.citizenHome:
      return _createRoute(CitizenHome());
    case AppRoute.providerHomeScreen:
      return _createRoute(ProviderHomeScreen());
    case AppRoute.profileProviderHome:
      return _createRoute(ProfileProviderScreen.fromHome());
    case AppRoute.governmentHome:
      return _createRoute(GovernmentHome());
    case AppRoute.chatScreen:
      final args = settings.arguments as ChatScreenArguments;
      return _createRoute(ChatScreen(provider: args.provider));
    case AppRoute.chatListScreen:
      return _createRoute(const ChatListScreen());
    case AppRoute.maintenanceTips:
      return _createRoute(MaintenanceTips());
    case AppRoute.aiAnalysis:
      return _createRoute(const AiAnalysis(imagePath: "imagePath"));
    case AppRoute.cameraWidgetSetUp:
      return _createRoute(CameraWidgetSetUp());
    case AppRoute.reportLibrary:
      return _createRoute(const ReportLibraryScreen());
    case AppRoute.analysisResultImage:
      if (settings.arguments is Map<String, dynamic>) {
        final args = settings.arguments as Map<String, dynamic>;
        return _createRoute(
          AnalysisResultImage(
            capturedImagePath: args['imagePath'],
            analysisResult: args['analysisResult'],
          ),
        );
      }
      final imagePath = settings.arguments as String?;
      return _createRoute(AnalysisResultImage(capturedImagePath: imagePath));
    case AppRoute.progressImageProssing:
      final capturedPath = settings.arguments as String?;
      return _createRoute(
        ProgressImageProcessing(capturedImagePath: capturedPath),
      );
    case AppRoute.viewFullReportSolution:
      if (settings.arguments is Map<String, dynamic>) {
        final args = settings.arguments as Map<String, dynamic>;
        return _createRoute(
          ViewFullReportSolution(
            capturedImagePath: args['imagePath'],
            analysisResult: args['analysisResult'],
          ),
        );
      }
      final imagePath = settings.arguments as String?;
      return _createRoute(ViewFullReportSolution(capturedImagePath: imagePath));
    case AppRoute.locationPickerScreen:
      final googleMapsApiKey = settings.arguments as String?;
      const String apiKey = "AIzaSyByCpjcEQ7hxgWJZ7QFRO_2XPqkfEyVNk4";
      return _createRoute(
        ReusableLocationPicker(googleMapsApiKey: googleMapsApiKey ?? apiKey),
      );
    case AppRoute.repairGuideScreen:
      return _createRoute(RepairGuideScreen());
    case AppRoute.bookProvider:
      final provider = settings.arguments as Provider?;
      return _createRoute(BookProviderScreen(provider: provider));
    case AppRoute.settingsScreen:
      return _createRoute(SettingsScreen());
    case AppRoute.personalDetails:
      return _createRoute(PersonalDetails(
        profileCubit: settings.arguments as ProfileCubit?,
      ));
    case AppRoute.notifications:
      return _createRoute(const NotificationsScreen());

    case AppRoute.MyBooKingProvider:
      return _createRoute(MyBooKingProvider());
    case AppRoute.HomeProvider:
      return _createRoute(HomeProvider());
    case AppRoute.SubscriptionStatus:
      return _createRoute(SubscriptionPlansScreen());
    case AppRoute.CheckoutScreen:
      return _createRoute(CheckoutScreen());
    case AppRoute.SuccessScreen:
      return _createRoute(SuccessScreen());
    case AppRoute.Schedule:
      return _createRoute(MyScheduleScreen());
    case AppRoute.BodyHomeProvider:
      return _createRoute(BodyHomeProvider());
    case AppRoute.MyRequestsScreen:
      return _createRoute(const MyRequestsScreen());
    case AppRoute.ProjectScreen:
      return _createRoute(const ProjectsScreen());
    case AppRoute.VillaInspectionScreen:
      return _createRoute(const VillaInspectionScreen());
    default:
      return _createRoute(
        const Scaffold(body: Center(child: Text('No Route Found'))),
      );
  }
}
