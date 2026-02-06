import 'package:build_guard/feature/providerHome/views/screens/provider_home_screen.dart';
import 'package:flutter/material.dart';

class ProviderScreen extends StatelessWidget {
  const ProviderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: ProviderHomeScreen.providerHome(),
    );
  }
}
