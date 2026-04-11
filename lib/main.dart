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

import 'build_gaurd.dart';
import 'core/di/service_locator.dart';

void main() async {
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


