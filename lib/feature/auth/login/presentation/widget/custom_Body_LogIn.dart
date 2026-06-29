import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_Bottom.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_text_login.dart';
import 'package:build_guard/feature/auth/login/presentation/widget/custom_Bottom_Login_media.dart';
import 'package:build_guard/feature/auth/login/presentation/widget/custom_Input_login.dart';
import 'package:build_guard/feature/auth/login/presentation/widget/custom_row_login.dart';
import 'package:build_guard/feature/citizen_profile/presentation/cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:build_guard/feature/auth/login/login_cubit/login_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';

class CustomBodyLogIn extends StatefulWidget {
  const CustomBodyLogIn({super.key});

  @override
  State<CustomBodyLogIn> createState() => _CustomBodyLogInState();
}

class _CustomBodyLogInState extends State<CustomBodyLogIn> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.instance<LoginCubit>(),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            final role = state.authResponse.user?.role ?? 'CITIZEN';
            final timestamp = DateTime.now().toIso8601String();
            debugPrint('--- [$timestamp] [CustomBodyLogIn] Navigating with role: $role ---');

            // Force refresh profile for the new user
            context.read<ProfileCubit>().getProfile();

            if (role == 'ENGINEER' || role == 'PROVIDER' || role == '1') {
              Navigator.pushReplacementNamed(context, AppRoute.HomeProvider);
            } else if (role == 'GOVERNMENT' || role == '2') {
              Navigator.pushReplacementNamed(context, AppRoute.governmentHome);
            } else if (role == 'CITIZEN' || role == '0') {
              Navigator.pushReplacementNamed(context, AppRoute.citizenHome);
            } else {
              debugPrint('--- [CustomBodyLogIn] Unexpected role: $role. Falling back to citizenHome. ---');
              Navigator.pushReplacementNamed(context, AppRoute.citizenHome);
            }
          } else if (state is LoginFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CustomInputLogin(
                    emailController: _emailController,
                    passwordController: _passwordController,
                  ),
                  const SizedBox(height: 12),
                  CustomRowLogin(onRememberMeChanged: () {}),
                  const SizedBox(height: 24),

                  state is LoginLoading
                      ? const CircularProgressIndicator()
                      : CustomBottom(
                          title: "Log In",
                          onTap: () {
                            if (_formKey.currentState!.validate()) {
                              LoginCubit.get(context).logIn(
                                email: _emailController.text.trim(),
                                password: _passwordController.text.trim(),
                              );
                            }
                          },
                        ),

                  const SizedBox(height: 24),
                  Row(
                    children: [
                      const Expanded(
                        child: Divider(
                          color: AppColors.greyColor,
                          thickness: 1,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          "Or",
                          style: TextStyle(
                            color: AppColors.greyColor,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      const Expanded(
                        child: Divider(
                          color: AppColors.greyColor,
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  CustomBottomLoginMedia(
                    title: "Continue with Google",
                    imagePath: "assets/images/Google.png",
                    onTap: () => _signInWithGoogle(),
                  ),
                  const SizedBox(height: 16),
                  CustomBottomLoginMedia(
                    title: "Continue with Facebook",
                    imagePath: "assets/images/facebook.png",
                    onTap: () {},
                  ),
                  const SizedBox(height: 16),
                  CustomBottomLoginMedia(
                    title: "Continue with Apple",
                    imagePath: "assets/images/apple.png",
                    onTap: () {
                      // Handle Apple login action
                    },
                  ),
                  const SizedBox(height: 40),
                  CustomTextLogin(
                    title: "Don't have an account? ",
                    title2: "Sign up",
                    onTap: () {
                      Navigator.pushNamed(context, AppRoute.signUp);
                    },
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _signInWithGoogle() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn.instance;

      await googleSignIn.initialize(
        serverClientId:
            "413623608993-u09m5gjoo1vn9mahsmh7bhc7rs6c7onm.apps.googleusercontent.com",
      );

      final GoogleSignInAccount googleUser = await googleSignIn.authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      final String? idToken = googleAuth.idToken;

      debugPrint('--- [CustomBodyLogIn] ID Token: $idToken ---');

      if (idToken == null) {
        throw Exception("فشل في الحصول على ID Token من جوجل");
      }

      if (!mounted) return;
      LoginCubit.get(context).loginWithGoogle(idToken);
    } catch (e) {
      if (!mounted) return;
      debugPrint('--- [CustomBodyLogIn] Google Sign In Error: $e ---');
      context.showSnackBar('حدث خطأ أثناء تسجيل الدخول عبر جوجل: $e');
    }
  }
}

extension ContextExtensions on BuildContext {
  void showSnackBar(String message, {bool isError = true}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Text(
          message,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
