import 'dart:io';

import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_Bottom.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_text_filed%20.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_title_text_login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/models/user_model.dart';
import '../../../../core/theme/AppTheme .dart';
import '../cubit/profile_cubit.dart';

class CustomBodyPersonalDetails extends StatefulWidget {
  const CustomBodyPersonalDetails({super.key});

  @override
  State<CustomBodyPersonalDetails> createState() =>
      _CustomBodyPersonalDetailsState();
}

class _CustomBodyPersonalDetailsState
    extends State<CustomBodyPersonalDetails> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isEditing = false;

  String? _selectedImagePath;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<ProfileCubit>();
    final currentState = cubit.state;

    if (currentState is ProfileSuccess) {
      _populateFields(currentState.user);
    } else {
      cubit.getProfile();
    }
  }

  void _populateFields(UserModel user) {
    _fullNameController.text = user.fullName ?? "";
    _emailController.text = user.email ?? "";
    _passwordController.text = "********";
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null && mounted) {
      setState(() {
        _selectedImagePath = image.path;
      });
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileSuccess) {
          _populateFields(state.user);
        }

        if (state is ProfileUpdated) {
          _populateFields(state.user);
          setState(() {
            _isEditing = false;
            _selectedImagePath = null;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: AppColors.primaryColor,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(16)),
              ),
              content: Text('تم تحديث البيانات بنجاح'),
            ),
          );
        }

        if (state is ProfileFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        final bool isLoading = state is ProfileLoading;
        final bool isUpdating = state is ProfileUpdating;

        UserModel? profile;
        if (state is ProfileSuccess) profile = state.user;
        if (state is ProfileUpdating) profile = state.user;
        if (state is ProfileUpdated) profile = state.user;

        ImageProvider? displayImage;
        if (_selectedImagePath != null) {
          displayImage = FileImage(File(_selectedImagePath!));
        } else if (profile?.image != null) {
          displayImage = profile!.image!.startsWith('http')
              ? NetworkImage(
            "${profile.image!}?v=${DateTime.now().millisecondsSinceEpoch}",
          )
              : FileImage(File(profile.image!));
        }

        return Skeletonizer(
          enabled: profile == null,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(height: 32),


                  Center(
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: displayImage ??
                              const AssetImage("assets/images/person.png"),
                        ),
                        if (_isEditing)
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: isUpdating ? null : _pickImage,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: AppColors.primaryColor,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.camera_alt,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),
                  Text(
                    profile?.fullName ?? "Loading...",
                    style: const TextStyle(
                      fontSize: 20,
                      color: Color(0xFF003D5B),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    profile?.email ?? "...",
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 32),

                  // ── Full Name ──
                  const CustomTitleTextFiledLogin(title: "Full Name"),
                  const SizedBox(height: 12),
                  CustomTextFiled(
                    readOnlyType: !_isEditing,
                    controller: _fullNameController,
                    hintText: "Enter your full name",
                    myColor: AppColors.primaryColor,
                    keyboardType: TextInputType.name,
                  ),
                  const SizedBox(height: 16),

                  // ── Email دايمًا read-only ──
                  const CustomTitleTextFiledLogin(title: "Email Address"),
                  const SizedBox(height: 12),
                  CustomTextFiled(
                    readOnlyType: true,
                    controller: _emailController,
                    hintText: "Your email",
                    keyboardType: TextInputType.emailAddress,
                    myColor: AppColors.primaryColor,
                  ),
                  const SizedBox(height: 16),

                  // ── Password دايمًا read-only ──
                  const CustomTitleTextFiledLogin(title: "Password"),
                  const SizedBox(height: 12),
                  CustomTextFiled(
                    readOnlyType: true,
                    controller: _passwordController,
                    hintText: "Your password",
                    isPassword: true,
                    keyboardType: TextInputType.visiblePassword,
                    myColor: AppColors.primaryColor,
                  ),
                  const SizedBox(height: 40),

                  CustomBottom(
                    title: _isEditing
                        ? (isUpdating ? "Updating..." : "Update Profile")
                        : "Edit Profile",
                    onTap: isUpdating
                        ? () {}
                        : () {
                      if (_isEditing) {
                        debugPrint('--- [UI] Update Button Clicked ---');
                        debugPrint('--- [UI] FullName to send: ${_fullNameController.text} ---');
                        debugPrint('--- [UI] ImagePath to send: $_selectedImagePath ---');
                        
                        context.read<ProfileCubit>().updateProfile(
                          newFullName: _fullNameController.text,
                          imagePath: _selectedImagePath,
                        );
                      } else {
                        setState(() => _isEditing = true);
                      }
                    },
                  ),

                  if (_isEditing) ...[
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: isUpdating
                          ? null
                          : () {
                        final s = context.read<ProfileCubit>().state;
                        if (s is ProfileSuccess) _populateFields(s.user);
                        setState(() {
                          _isEditing = false;
                          _selectedImagePath = null;
                        });
                      },
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ],

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}