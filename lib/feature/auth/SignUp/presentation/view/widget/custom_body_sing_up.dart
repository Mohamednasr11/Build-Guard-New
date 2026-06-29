import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/sign_up_cubit/sign_up_cubit.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/Custom_Input_SingUp.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_Bottom.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_InputRole_Selection.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_text_ingUp.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_text_login.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_title_text_login.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../../../../../core/constant/color_const.dart';
import '../../../../../citizen_profile/presentation/cubit/profile_cubit.dart';

class CustomBodySingUp extends StatefulWidget {
  const CustomBodySingUp({super.key});

  @override
  State<CustomBodySingUp> createState() => _CustomBodySingUpState();
}

class _CustomBodySingUpState extends State<CustomBodySingUp> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? selectedRole;
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  UserRole _mapStringToUserRole(String? role) {
    switch (role) {
      case 'Service Provider':
        return UserRole.provider;
      case 'Government Entity':
        return UserRole.government;
      case 'Citizen':
        return UserRole.user;
      default:
        return UserRole.user;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.instance<SignUpCubit>(),
      child: BlocConsumer<SignUpCubit, SignUpState>(
        listener: (context, state) {
          if (state is SignUpSuccess) {
            // Clear any previous profile data
            context.read<ProfileCubit>().clearProfile();

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: AppColors.primaryColor,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
                content: Text(
                  'Account created successfully! Please log in.',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            );
            Navigator.pushReplacementNamed(context, AppRoute.logInScreen);
          } else if (state is SignUpFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
          }
        },
        builder: (context, state) {
          return Form(
            key: _formKey,
            child: Column(
              children: [
                CustomInputSingUp(
                  emailController: _emailController,
                  passwordController: _passwordController,
                  fullNameController: _fullNameController,
                ),
                const SizedBox(height: 24),
                CustomTitleTextFiledLogin(
                  imagePath: "assets/images/selectRole.png",
                  title: "Select your role",
                ),
                const SizedBox(height: 5),
                CustomInputRoleSelection(
                  onSaved: (value) {
                    selectedRole = value;
                  },
                ),
                const SizedBox(height: 24),
                const CustomTextSingUp(),
                const SizedBox(height: 16),
                if (state is SignUpLoading)
                  const CircularProgressIndicator()
                else
                  CustomBottom(
                    title: "Sign up",
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        final mappedRole = _mapStringToUserRole(selectedRole);
                        debugPrint(
                          '--- [CustomBodySingUp] selectedRole string: $selectedRole, mappedRole enum: $mappedRole ---',
                        );
                        SignUpCubit.get(context).signUp(
                          fullName: _fullNameController.text.trim(),
                          email: _emailController.text.trim(),
                          password: _passwordController.text.trim(),
                          selectedRole: mappedRole,
                        );
                      }
                    },
                  ),
                const SizedBox(height: 80),
                CustomTextLogin(
                  title: "You have an account? ",
                  title2: "Log in",
                  onTap: () {
                    Navigator.pushNamed(context, AppRoute.logInScreen);
                  },
                ),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }
}
