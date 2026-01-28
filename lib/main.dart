import 'package:build_guard/core/routes/generat.dart';
import 'package:build_guard/core/routes/route.dart';

import 'package:flutter/material.dart';

void main() {
  runApp(const BuildGuard());
}

class BuildGuard extends StatelessWidget {
  const BuildGuard({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

      onGenerateRoute: generatedRoute,
      initialRoute: AppRoute.SplashScreen,
      debugShowCheckedModeBanner: false,
    );
  }
}




