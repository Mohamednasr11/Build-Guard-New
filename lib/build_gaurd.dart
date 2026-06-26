import 'package:build_guard/core/theme/ThemeProvider.dart';
import 'package:build_guard/feature/auth/login/login_cubit/login_cubit.dart';
import 'package:build_guard/feature/citizen_profile/presentation/cubit/profile_cubit.dart';
import 'package:build_guard/feature/provider/provider_profile/presentation/cubit/provider_cubit.dart';
import 'package:build_guard/feature/provider/provider_profile/data/repo/provider_repo.dart' as profile_provider_repo;
import 'package:build_guard/feature/provider/provider_profile/database/provider_database.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';

import 'core/routes/generat.dart';
import 'core/routes/route.dart';
import 'feature/auth/login/data/repo/login_repo.dart';
import 'feature/booking_role/presentation/cubit/booking_role_cubit.dart';
import 'feature/service_provider_Home/bloc/search_bloc.dart';

class BuildGuard extends StatelessWidget {
  const BuildGuard({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SearchBloc()),
        BlocProvider(create: (context) =>  ThemeCubit()),
        BlocProvider(create: (context)=>LoginCubit(GetIt.instance<LoginRepo>())),
        BlocProvider(create: (context) => GetIt.instance<ProfileCubit>()),
        BlocProvider(create: (context) => ProviderCubit(
          profile_provider_repo.ProviderRepo(DatabaseHelper.instance),
        )),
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

            themeMode: themeMode,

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
              scaffoldBackgroundColor: const Color(0xFF121212),
            ),

            onGenerateRoute: generatedRoute,
            initialRoute: AppRoute.splashScreen,
          );
        },
      ),
    );
  }
}
