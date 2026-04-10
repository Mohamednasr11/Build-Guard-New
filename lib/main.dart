import 'package:build_guard/core/routes/generat.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/core/theme/ThemeProvider.dart';
import 'package:build_guard/feature/booking_role/presentation/cubit/booking_role_cubit.dart';
import 'package:build_guard/feature/service_provider_Home/bloc/search_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/di/service_locator.dart';

void main() async {
  // التأكد من تهيئة الإضافات قبل تشغيل التطبيق
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();
  ServiceLocator.init();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('ar'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      child: ChangeNotifierProvider(
        create: (_) => ThemeProvider(),
        child: const BuildGuard(),
      ),
    ),
  );
}

class BuildGuard extends StatelessWidget {
  const BuildGuard({super.key});

  @override
  Widget build(BuildContext context) {
    // مراقبة حالة الثيم من الـ Provider
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SearchBloc()),
        BlocProvider(create: (context) => BookingRoleCubit()..loadBookings()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            // إعدادات اللغة (Localization)
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,

            debugShowCheckedModeBanner: false,

            // إعدادات الثيم (Light & Dark)
            themeMode: themeProvider.isDarkMode
                ? ThemeMode.dark
                : ThemeMode.light,

            // الثيم الفاتح
            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.light,
              colorSchemeSeed: const Color(0xFF003D5B),
              scaffoldBackgroundColor: const Color(0xFFF2F2F2),
              appBarTheme: const AppBarTheme(
                backgroundColor: Colors.transparent,
                elevation: 0,
                centerTitle: true,
              ),
            ),

            // الثيم الداكن
            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              colorSchemeSeed: const Color(0xFF003D5B),
              scaffoldBackgroundColor: const Color(
                0xFF121212,
              ), // لون خلفية داكن مريح
            ),

            onGenerateRoute: generatedRoute,
            initialRoute: AppRoute.SplashScreen,
          );
        },
      ),
    );
  }
}
