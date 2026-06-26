import 'dart:io';
import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_Bottom.dart';
import 'package:build_guard/feature/provider/provider_profile/data/model/provider_entity.dart';
import 'package:build_guard/feature/provider/provider_profile/presentation/cubit/provider_cubit.dart';
import 'package:build_guard/feature/provider/provider_profile/presentation/cubit/provider_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

class AddProviderScreen extends StatefulWidget {
  const AddProviderScreen({super.key});

  @override
  State<AddProviderScreen> createState() => _AddProviderScreenState();
}

class _AddProviderScreenState extends State<AddProviderScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _specController = TextEditingController();
  final _aboutMeController = TextEditingController();
  final _skillsController = TextEditingController();

   List<String> _skills = [];
  String? _pickedImagePath;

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
      });
    }
  }

  void _removeSkill(String skill) {
    setState(() {
      _skills.remove(skill);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _specController.dispose();
    _aboutMeController.dispose();
    _skillsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProviderCubit, ProviderState>(
      listener: (context, state) {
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
              'Add New Provider',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xff013958),
              ),
            ),
          ),
          body: IgnorePointer(
            ignoring: isLoading,
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAvatar(),
                      SizedBox(height: 24.h),
                      _buildTextField("Full Name", _nameController),
                      _buildTextField("Email", _emailController, keyboardType: TextInputType.emailAddress),
                      _buildTextField("Phone", _phoneController, keyboardType: TextInputType.phone),
                      _buildTextField("Password", _passwordController, obscureText: true),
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
                        title: isLoading ? "جارٍ الحفظ..." : "Add Provider",
                        onTap: isLoading ? null : () {
                          final newProvider = ProviderEntity(
                            name: _nameController.text.trim(),
                            email: _emailController.text.trim(),
                            phone: _phoneController.text.trim(),
                            password: _passwordController.text.trim(),
                            bio: _aboutMeController.text.trim(),
                            image: _pickedImagePath,
                            skills: _skills,
                            profession: _specController.text.trim(),
                          );
                          context.read<ProviderCubit>().addProvider(newProvider);
                        },
                      ),
                    ],
                  ),
                ),
                if (isLoading)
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
                      height: 24.h),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          const Text(
            "Add Photo",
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
    TextInputType? keyboardType,
    bool obscureText = false,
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
            keyboardType: keyboardType,
            obscureText: obscureText,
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
                  vertical: 12.h),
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
