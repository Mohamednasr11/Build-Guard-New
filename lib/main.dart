import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'build_gaurd.dart';
import 'core/di/service_locator.dart';
import 'core/theme/ThemeProvider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final String serverClientId =
      "812597215858-9umd86vuf2kqjlrselfrjs1uurkgh526.apps.googleusercontent.com";
  await GoogleSignIn.instance.initialize(serverClientId: serverClientId);
  ServiceLocator.init();
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('ar'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      child: BlocProvider(
        create: (context) => ThemeCubit(),
        child: const BuildGuard(),
      ),
    ),
  );
}
