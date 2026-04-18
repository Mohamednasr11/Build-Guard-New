import 'package:build_guard/feature/service_provider_profile/presentation/screen/profile_service_screen.dart';
import 'package:flutter/material.dart';

class ProfileProvider extends StatelessWidget {
  const ProfileProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: ProfileProviderScreen.fromHome());
  }
}
