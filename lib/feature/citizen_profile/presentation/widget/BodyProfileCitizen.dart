import 'dart:io';

import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/auth/logout/cubit/logout_cubit.dart';
import 'package:build_guard/feature/citizen_profile/presentation/widget/ProfileMenuTile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../cubit/profile_cubit.dart';
import '../../../../core/models/user_model.dart';

class BodyProfileCitizen extends StatefulWidget {
  const BodyProfileCitizen({super.key});

  @override
  State<BodyProfileCitizen> createState() => _BodyProfileCitizenState();
}

class _BodyProfileCitizenState extends State<BodyProfileCitizen> {
  @override
  void initState() {
    super.initState();

    final cubit = context.read<ProfileCubit>();

    if (cubit.state is! ProfileSuccess) {
      cubit.getProfile();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final bool isLoading = state is ProfileLoading;

        UserModel? profile;

        if (state is ProfileSuccess) profile = state.user;
        if (state is ProfileUpdating) profile = state.user;
        if (state is ProfileUpdated) profile = state.user;

        ImageProvider? displayImage;
        if (profile?.image != null) {
          displayImage = profile!.image!.startsWith('http')
              ? NetworkImage(
            "${profile.image!}?v=${DateTime.now().millisecondsSinceEpoch}",
          )
              : FileImage(File(profile.image!));
        }

        return Skeletonizer(
          enabled: isLoading,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Column(
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: displayImage ??
                        const AssetImage("assets/images/person.png"),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  profile?.fullName ?? "Loading...",
                  style: const TextStyle(
                    color: Color(0xFF003D5B),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  profile?.email ?? "...",
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 30),
                ProfileMenuTile(
                  icon: "assets/icon/personal.svg",
                  title: "Personal Details",
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoute.personalDetails,
                      arguments: context.read<ProfileCubit>(),
                    );
                  },
                ),
                ProfileMenuTile(
                  icon: "assets/icon/setting.svg",
                  title: "Settings",
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoute.settingsScreen,
                    );
                  },
                ),
                ProfileMenuTile(
                  icon: "assets/icon/logout.svg",
                  title: "Log Out",
                  iconColor: Colors.red,
                  textColor: Colors.red,
                  onTap: () => _showLogoutDialog(context),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider(
        create: (_) => GetIt.instance<LogoutCubit>(),
        child: BlocConsumer<LogoutCubit, LogoutState>(
          listener: (context, state) {
            if (state is LogoutSuccess) {
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoute.logInScreen,
                    (route) => false,
              );
            } else if (state is LogoutFailure) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage)),
              );
            }
          },
          builder: (context, state) {
            return AlertDialog(
              backgroundColor: Colors.white,
              insetPadding: const EdgeInsets.symmetric(horizontal: 20),
              contentPadding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              content: Container(
                width: 339,
                height: 193,
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Log Out",
                      style: TextStyle(
                        color: Color(0xFF003D5B),
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Are you sure you want to log out?",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF757575),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(
                          width: 112,
                          height: 44,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF003D5B),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: state is LogoutLoading
                                ? null
                                : () {
                              context.read<LogoutCubit>().logout();
                            },
                            child: state is LogoutLoading
                                ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                                : const Text(
                              "Yes",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 112,
                          height: 44,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Color(0xFF003D5B),
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: const Text(
                              "No",
                              style: TextStyle(
                                color: Color(0xFF003D5B),
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}