import 'package:build_guard/core/routes/generat.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/booking_role/presentation/cubit/booking_role_cubit.dart';
import 'package:build_guard/feature/providerHome/bloc/search_bloc.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BuildGuard());
}

class BuildGuard extends StatelessWidget {
  const BuildGuard({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SearchBloc()),
        BlocProvider(create: (context) => BookingRoleCubit()..loadBookings()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, __) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            ),
            onGenerateRoute: generatedRoute,
            initialRoute: AppRoute.SplashScreen,
          );
        },
      ),
    );
  }
}
