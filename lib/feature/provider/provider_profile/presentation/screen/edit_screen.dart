import 'dart:io';
import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/core/storage/secure_storage_service.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_Bottom.dart';
import 'package:build_guard/feature/citizen_profile/presentation/cubit/profile_cubit.dart';
import 'package:build_guard/feature/provider/provider_profile/data/model/provider_entity.dart';
import 'package:build_guard/feature/provider/provider_profile/presentation/cubit/provider_cubit.dart';
import 'package:build_guard/feature/provider/provider_profile/presentation/cubit/provider_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

class EditProviderScreen extends StatefulWidget {
  const EditProviderScreen({super.key});

  @override
  State<EditProviderScreen> createState() => _EditProviderScreenState();
}

class _EditProviderScreenState extends State<EditProviderScreen> {
  final _nameController = TextEditingController();
  final _specController = TextEditingController();
  final _aboutMeController = TextEditingController();
  final _skillsController = TextEditingController();

  List<String> _skills = [];
  String? _pickedImagePath;
  ProviderEntity? _currentProvider;

  @override
  void initState() {
    super.initState();
    _loadProviderData();
  }

  Future<void> _loadProviderData() async {
    final email = await SecureStorageService.getEmail();
    if (email != null && mounted) {
      context.read<ProviderCubit>().fetchProviderByEmail(email);
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _pickedImagePath = pickedFile.path;
      });
    }
  }

  void _addSkill() {
    if (_skillsController.text.isNotEmpty) {
      setState(() {
        _skills.add(_skillsController.text.trim());
        _skillsController.clear();
      });
    }
  }

  void _removeSkill(String skill) {
    setState(() {
      _skills.remove(skill);
    });
  }

  Future<void> _saveData() async {
    final email = await SecureStorageService.getEmail();
    if (email == null || _currentProvider == null) return;

    final finalImage = _pickedImagePath ?? _currentProvider!.image;

    // تحديث الـ ProfileCubit للـ API (الاسم والصورة)
    if (mounted) {
      try {
        await context.read<ProfileCubit>().updateProfile(
          newFullName: _nameController.text.trim(),
          imagePath: finalImage,
        );
      } catch (e) {
        debugPrint('API update error: $e');
      }
    }

    // تحديث الـ ProviderCubit للبيانات المحلية
    final updatedProvider = _currentProvider!.copyWith(
      name: _nameController.text.trim(),
      profession: _specController.text.trim(),
      bio: _aboutMeController.text.trim(),
      skills: _skills,
      image: finalImage,
    );

    if (mounted) {
      context.read<ProviderCubit>().updateProviderByEmail(updatedProvider, email);
    }

    // تحديث الـ SecureStorage
    await SecureStorageService.saveFullName(_nameController.text.trim());
    if (finalImage != null) {
      await SecureStorageService.saveProfileImage(finalImage);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _specController.dispose();
    _aboutMeController.dispose();
    _skillsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProviderCubit, ProviderState>(
      listenWhen: (previous, current) => current is ProviderSuccess || current is ProviderError || current is ProviderSingleLoaded,
      listener: (context, state) {
        if (state is ProviderSingleLoaded && _currentProvider == null) {
          _currentProvider = state.provider;
          _nameController.text = state.provider.name;
          _specController.text = state.provider.profession ?? '';
          _aboutMeController.text = state.provider.bio ?? state.provider.about ?? '';
          _skills = state.provider.skills ?? [];
          setState(() {});
        }

        if (state is ProviderSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: const Color(0xff013958),
              content: Text(state.message),
            ),
          );
          Navigator.pop(context, true);
        }

        if (state is ProviderError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text(state.message),
            ),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is ProviderLoading;

        return Scaffold(
          backgroundColor: const Color(0xffE0E0E0),
          appBar: AppBar(
            toolbarHeight: 120,
            title: const Text(
              'Edit My Profile',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
          body: IgnorePointer(
            ignoring: isLoading,
            child: Stack(
              children: [
                if (state is! ProviderLoading && state is! ProviderInitial)
                  SingleChildScrollView(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildAvatar(),
                        SizedBox(height: 24.h),
                        _buildTextField("Full Name", _nameController),
                        _buildTextField("Specialization", _specController),
                        _buildTextField("About Me", _aboutMeController, maxLines: 4),
                        SizedBox(height: 20.h),
                        const Text(
                          "Skills",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        _buildSkillInput(),
                        _buildSkillsWrap(),
                        SizedBox(height: 40.h),
                        CustomBottom(
                          title: isLoading ? "جارٍ الحفظ..." : "Save Changes",
                          onTap: isLoading ? null : () async => _saveData(),
                        ),
                      ],
                    ),
                  ),
                if (isLoading || state is ProviderInitial)
                  const Center(
                    child: CircularProgressIndicator(),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAvatar() {
    ImageProvider<Object> getImage() {
      if (_pickedImagePath != null) {
        return FileImage(File(_pickedImagePath!));
      }
      if (_currentProvider?.image != null && _currentProvider!.image!.isNotEmpty) {
        return FileImage(File(_currentProvider!.image!));
      }
      return const AssetImage(AppImages.providerImage);
    }

    return Center(
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Center(
                child: Container(
                  width: 110.w,
                  height: 110.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 5.w),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .1),
                        blurRadius: 10.r,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: CircleAvatar(
                    radius: 50.r,
                    backgroundImage: getImage(),
                  ),
                ),
              ),
              Positioned(
                bottom: 4.w,
                right: 120.h,
                child: GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: 15.r,
                    backgroundColor: Colors.white,
                    child: SvgPicture.asset(
                      AppImages.camera,
                      width: 24.w,
                      height: 24.h,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          const Text(
            "Change Photo",
            style: TextStyle(fontSize: 14, color: Color(0xff4C4C4C)),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8.h),
          TextField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillInput() {
    return Container(
      margin: EdgeInsets.only(top: 8.h, bottom: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _skillsController,
              decoration: InputDecoration(
                hintText: "Add New Skill",
                hintStyle: TextStyle(
                  color: const Color(0xff797979),
                  fontSize: 14.sp,
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 12.h,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
          GestureDetector(
            onTap: _addSkill,
            child: Container(
              margin: EdgeInsets.all(8.r),
              padding: EdgeInsets.all(6.r),
              decoration: BoxDecoration(
                color: const Color(0xff013958),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(Icons.add, color: Colors.white, size: 20.r),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsWrap() {
    return Wrap(
      spacing: 10.w,
      runSpacing: 10.h,
      children: _skills.map((skill) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: const Color(0xffF1F5F9),
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                skill,
                style: TextStyle(
                  color: const Color(0xff013958),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 8.w),
              GestureDetector(
                onTap: () => _removeSkill(skill),
                child: Icon(
                  Icons.close,
                  size: 16.r,
                  color: const Color(0xff013958),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
