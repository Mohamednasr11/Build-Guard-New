// import 'package:build_guard/core/theme/theme_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import 'build_gaurd.dart';
// import 'core/di/service_locator.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await EasyLocalization.ensureInitialized();
//   final prefs = await SharedPreferences.getInstance();
//   await prefs.clear();
//   ServiceLocator.init();

//   runApp(
//     EasyLocalization(
//       supportedLocales: const [Locale('ar'), Locale('en')],
//       path: 'assets/translations',
//       fallbackLocale: const Locale('ar'),
//       child: ChangeNotifierProvider(
//         create: (_) => ThemeProvider(),
//         child: const BuildGuard(),
//       ),
//     ),
//   );
// }

import 'package:build_guard/core/theme/theme_provider.dart';
import 'package:flutter/material.dart';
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
  print('hassan mohamed');

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('ar'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
          // يمكن إضافة المزيد من الـ Providers هنا عند الحاجة
        ],
        child: const BuildGuard(),
      ),
    ),
  );
}
