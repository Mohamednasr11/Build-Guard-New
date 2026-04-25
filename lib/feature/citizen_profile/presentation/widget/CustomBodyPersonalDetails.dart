import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_text_filed%20.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_title_text_login.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_Bottom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../cubit/profile_cubit.dart';

class CustomBodyPersonalDetails extends StatefulWidget {
  const CustomBodyPersonalDetails({super.key});

  @override
  State<CustomBodyPersonalDetails> createState() =>
      _CustomBodyPersonalDetailsState();
}

class _CustomBodyPersonalDetailsState extends State<CustomBodyPersonalDetails> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final String _defaultName = "guest";
  final String _defaultEmail = "guest123@gmail.com";
  final String _defaultPassword = "guest123";

  @override
  void initState() {
    super.initState();
    final cubit = context.read<ProfileCubit>();
    final currentState = cubit.state;

    if (currentState is ProfileSuccess) {
      _nameController.text = currentState.profileData.fullName ?? _defaultName;
      _emailController.text = currentState.profileData.email ?? _defaultEmail;
      _passwordController.text = currentState.profileData.password ?? _defaultPassword;
    } else {
      _nameController.text = _defaultName;
      _emailController.text = _defaultEmail;
      _passwordController.text = _defaultPassword;
      cubit.getProfile();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileSuccess) {
          _nameController.text = state.profileData.fullName ?? _defaultName;
          _emailController.text = state.profileData.email ?? _defaultEmail;
          _passwordController.text = state.profileData.password ?? _defaultPassword;
        }

        if (state is ProfileFailure) {
          _nameController.text = _defaultName;
          _emailController.text = _defaultEmail;
          _passwordController.text = _defaultPassword;
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("${state.message}. Using default data."),
              backgroundColor: Colors.orange,
            ),
          );
        }
      },
      builder: (context, state) {
        final bool isLoading = state is ProfileLoading;
        final profile = (state is ProfileSuccess) ? state.profileData : null;

        return Skeletonizer(
          enabled: isLoading,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 32),

                Center(
                  child: Stack(
                    children: [
                      const CircleAvatar(
                        radius: 50,
                        backgroundImage: AssetImage("assets/images/person.png"),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.grey[400],
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.edit,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                Text(
                  profile?.fullName ?? _defaultName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  profile?.email ?? _defaultEmail,
                  style: const TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 32),

                const CustomTitleTextFiledLogin(title: "Full Name"),
                const SizedBox(height: 12),
                CustomTextFiled(
                  readOnlyType: true,
                  controller: _nameController,
                  hintText: "Full Name",
                  myColor: AppColors.primaryColor,
                  keyboardType: TextInputType.name,
                ),

                const SizedBox(height: 16),

                const CustomTitleTextFiledLogin(title: "Email Address"),
                const SizedBox(height: 12),
                CustomTextFiled(
                  readOnlyType: true,
                  controller: _emailController,
                  hintText: "Email Address",
                  keyboardType: TextInputType.emailAddress,
                  myColor: AppColors.primaryColor,
                ),

                const SizedBox(height: 16),

                const CustomTitleTextFiledLogin(title: "Password"),
                const SizedBox(height: 12),
                CustomTextFiled(
                  readOnlyType: false,
                  controller: _passwordController,
                  hintText: "Enter Password",
                  keyboardType: TextInputType.visiblePassword,
                  isPassword: true,
                  myColor: AppColors.primaryColor,
                ),

                const SizedBox(height: 40),

                CustomBottom(
                  title: "Update Profile",
                  onTap: () => isLoading
                      ? null
                      : () {
                        },
                ),

                const SizedBox(height: 32),
              ],
            ),
          ),
        );
      },
    );
  }
}
