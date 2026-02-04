import 'package:build_guard/core/routes/generat.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/providerHome/bloc/search_bloc.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BuildGuard());
}

class BuildGuard extends StatelessWidget {
  const BuildGuard({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => SearchBloc(),
        ),

      ],
      child: MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),

        onGenerateRoute: generatedRoute,
        initialRoute: AppRoute.providerHome,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
