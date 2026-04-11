import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/routes/generat.dart';
import 'core/routes/route.dart';
import 'core/theme/ThemeProvider.dart';
import 'feature/booking_role/presentation/cubit/booking_role_cubit.dart';
import 'feature/service_provider_Home/bloc/search_bloc.dart';
import 'feature/service_provider_Home/models/service.dart';
class BuildGuard extends StatelessWidget {
  const BuildGuard({super.key});

  @override
  Widget build(BuildContext context) {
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
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,

            debugShowCheckedModeBanner: false,

            themeMode: themeProvider.isDarkMode
                ? ThemeMode.dark
                : ThemeMode.light,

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