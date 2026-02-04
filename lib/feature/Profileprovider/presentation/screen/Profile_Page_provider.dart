import 'package:build_guard/feature/Profileprovider/view/profile_provider_screen.dart';
import 'package:flutter/material.dart';

class ProfileProvider extends StatelessWidget {
  const ProfileProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: ProfileProviderScreen.fromHome());
  }
}
