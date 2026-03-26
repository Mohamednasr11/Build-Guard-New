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

class CustomBodySingUp extends StatefulWidget {
  const CustomBodySingUp({super.key});

  @override
  State<CustomBodySingUp> createState() => _CustomBodySingUpState();
}

class _CustomBodySingUpState extends State<CustomBodySingUp> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? selectedRole;
  final _userNameController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _userNameController.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.instance<SignUpCubit>(),
      child: BlocConsumer<SignUpCubit, SignUpState>(
        listener: (context, state) {
          if (state is SignUpSuccess) {
            _navigateByRole(context, selectedRole);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Account created successfully!')),
            );
            Navigator.pushNamed(context, AppRoute.logInScreen);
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
                  userNameController: _userNameController,
                  emailController: _emailController,
                  passwordController: _passwordController,
                  fullNameController: _fullNameController,
                ),
                SizedBox(height: 24),
                CustomTitleTextFiledLogin(
                  imagePath: "assets/images/selectRole.png",
                  title: "Select your role",
                ),
                SizedBox(height: 5),

                CustomInputRoleSelection(
                  onSaved: (value) {
                    selectedRole = value;
                  },
                ),
                SizedBox(height: 24),
                CustomTextSingUp(),
                SizedBox(height: 16),
                if (state is SignUpLoading)
                  const CircularProgressIndicator()
                else
                  CustomBottom(
                    title: "Sign up",
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        SignUpCubit.get(context).signUp(
                          fullName: _userNameController.text.trim(),
                          userName: _userNameController.text.trim(),
                          email: _emailController.text.trim(),
                          password: _passwordController.text.trim(),
                        );
                      }
                    },
                  ),
                SizedBox(height: 80),
                CustomTextLogin(
                  title: "You have an account? ",
                  title2: "Log in",

                  onTap: () {
                    Navigator.pushNamed(context, AppRoute.logInScreen);
                  },
                ),
                SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }
}

void _navigateByRole(BuildContext context, String? selectedRole) {
  if (selectedRole == null) return;

  switch (selectedRole) {
    case 'Citizen':
      Navigator.pushReplacementNamed(context, AppRoute.citizenHome);
      break;

    case 'Service Provider':
      Navigator.pushReplacementNamed(context, AppRoute.providerHomeScreen);
      break;

    case 'Government Entity':
      Navigator.pushReplacementNamed(context, AppRoute.governmentHome);
      break;

    default:
      return;
  }
}
