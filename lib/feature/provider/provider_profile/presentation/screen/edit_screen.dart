import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_Bottom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../service_provider_profile/viewmodel/profile_view_model.dart';

class EditProviderScreen extends StatefulWidget {
  final ProfileViewModel? viewModel;

  const EditProviderScreen({super.key, this.viewModel});

  @override
  State<EditProviderScreen> createState() => _EditProviderScreenState();
}

class _EditProviderScreenState extends State<EditProviderScreen> {
  final _nameController = TextEditingController();
  final _specController = TextEditingController();
  final _aboutMeController = TextEditingController();
  final _skillsController = TextEditingController();

  List<String> _skills = [];

  @override
  void initState() {
    super.initState();
    if (widget.viewModel != null) {
      _nameController.text = widget.viewModel!.displayName;
      _specController.text = widget.viewModel!.displayProfession;
      _aboutMeController.text = widget.viewModel!.aboutText;
      _skills = List.from(widget.viewModel!.skills);
    }
  }

  void _addSkill() {
    if (_skillsController.text.isNotEmpty) {
      setState(() {
        _skills.add(_skillsController.text.trim());
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE0E0E0),
      appBar: AppBar(
        title: const Text(
          'Edit My Profile',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAvatar(),
            SizedBox(height: 24.h),
            _buildTextField("Full Name", _nameController, isPending: true),
            _buildTextField("Specialization", _specController, isPending: true),
            _buildTextField("About Me", _aboutMeController, maxLines: 4),
            SizedBox(height: 20.h),
            const Text(
              "Skills",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            _buildSkillInput(),
            _buildSkillsWrap(),
            SizedBox(height: 40.h),
            CustomBottom(title: "Save Changes", onTap: _saveData),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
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
                    backgroundImage: const AssetImage(AppImages.providerImage),
                  ),
                ),
              ),
              Positioned(
                bottom: 4.w,
                right: 120.h,
                child: CircleAvatar(
                  radius: 15.r,
                  backgroundColor: const Color(0xff013958),
                  child: SvgPicture.asset(
                    AppImages.camera,
                    width: 15.w,
                    height: 15.h,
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
    bool isPending = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              if (isPending) ...[
                SizedBox(width: 8.w),
                const Text(
                  "* Pending Approval",
                  style: TextStyle(color: Color(0xff797979), fontSize: 14),
                ),
              ],
            ],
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
                onTap: () {
                  setState(() {
                    _skills.remove(skill);
                  });
                },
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

  void _saveData() {
    final highlightStyle = TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w700,
      color: const Color(0xFF4D4D4D),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(AppIcons.editProfileProSuccess),
            SizedBox(height: 16.h),
            const Text(
              "Updates Submitted",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Color(0xff242424),
              ),
            ),
            SizedBox(height: 12.h),
            Text.rich(
              TextSpan(
                text: "Please note that changing your ",
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xff757575),
                  height: 1.5,
                ),
                children: [
                  TextSpan(text: "Name", style: highlightStyle),
                  const TextSpan(text: " or "),
                  TextSpan(text: "Specialization", style: highlightStyle),
                  const TextSpan(
                    text: " requires admin approval and may take up to ",
                  ),
                  TextSpan(text: "24h ", style: highlightStyle),
                  const TextSpan(text: "to appear."),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                backgroundColor: const Color(0xff013958),
                minimumSize: Size(double.infinity, 45.h),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text(
                "Done",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
