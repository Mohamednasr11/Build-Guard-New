import 'dart:convert';
import 'dart:io';

import 'package:build_guard/feature/provider/provider_profile/database/provider_database.dart';
import 'package:build_guard/feature/service_provider_profile/models/previous_work.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

class PreviousWorkTab extends StatefulWidget {
  final PreviousWorkProfileProvider previousWork;
  final String providerId;
  final VoidCallback? onSaved;
  final String? userRole;

  const PreviousWorkTab({
    super.key,
    required this.previousWork,
    required this.providerId,
    this.onSaved,
    this.userRole,
  });

  @override
  State<PreviousWorkTab> createState() => _PreviousWorkTabState();
}

class _PreviousWorkTabState extends State<PreviousWorkTab> {
  bool _isEditMode = false;
  bool _isSaving = false;
  late List<String> _images;

  @override
  void initState() {
    super.initState();
    _images = List.from(widget.previousWork.images);
  }

  // ─── Image Picker ───────────────────────────────────────────

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (picked != null) {
      setState(() => _images.add(picked.path));
    }
  }

  void _removeImage(int index) {
    setState(() => _images.removeAt(index));
  }

  // ─── Save ────────────────────────────────────────────────────

  Future<void> _save() async {
    setState(() => _isSaving = true);

    try {
      final id = int.tryParse(widget.providerId) ?? 1;
      await DatabaseHelper.instance.updateProviders({
        'id': id,
        'previous_work': jsonEncode(_images),
      });

      if (!mounted) return;
      setState(() => _isEditMode = false);
      widget.onSaved?.call();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to save: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _cancelEdit() {
    setState(() {
      _images = List.from(widget.previousWork.images); // reset
      _isEditMode = false;
    });
  }

  // ─── Build ────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .06),
              blurRadius: 12.r,
              offset: Offset(0.w, 4.h),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(),
            SizedBox(height: 16.h),
            _images.isEmpty && !_isEditMode ? _emptyState() : _buildGrid(),
          ],
        ),
      ),
    );
  }

  // ─── Header Row ─────────────────────────────────────────────

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Previous Work',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: const Color(0xff121212),
          ),
        ),
        // Edit / Done / Saving indicator
        if (_isSaving)
          SizedBox(
            width: 20.w,
            height: 20.h,
            child: const CircularProgressIndicator(
              strokeWidth: 2,
              color: Color(0xff013958),
            ),
          )
        else if (_isEditMode)
          Row(
            children: [
              SizedBox(width: 12.w),

              GestureDetector(
                onTap: _save,
                child: Text(
                  'Done',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14.sp,
                    color: const Color(0xFF013958),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          )
        else if (widget.userRole == '1' ||
            widget.userRole == 'ENGINEER' ||
            widget.userRole == 'PROVIDER')
          GestureDetector(
            onTap: () => setState(() => _isEditMode = true),
            child: Text(
              'Edit',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14.sp,
                color: const Color(0xff013958),
                fontWeight: FontWeight.w600,
              ),
            ),
          )
        else
          const SizedBox.shrink(),
      ],
    );
  }

  // ─── Grid ────────────────────────────────────────────────────

  Widget _buildGrid() {
    final int itemCount = _isEditMode ? _images.length + 1 : _images.length;
    return GridView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10.w,
        mainAxisSpacing: 10.h,
        childAspectRatio: 1,
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        if (_isEditMode && index == 0) {
          return _buildAddNewCell();
        }
        final imageIndex = _isEditMode ? index - 1 : index;
        final imagePath = _images[imageIndex];

        return _isEditMode
            ? _buildEditableImageCell(imagePath, imageIndex)
            : _buildViewImageCell(imagePath);
      },
    );
  }

  // ─── Cells ───────────────────────────────────────────────────

  Widget _buildAddNewCell() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xffF5F5F5),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: const Color(0xffCCCCCC), width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, color: const Color(0xff013958), size: 28.r),
            SizedBox(height: 4.h),
            Text(
              'Add New',
              style: TextStyle(
                fontSize: 11.sp,
                color: const Color(0xff013958),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEditableImageCell(String imagePath, int index) {
    return Stack(
      children: [
        _imageWidget(imagePath),
        Positioned(
          top: 4.h,
          right: 4.w,
          child: GestureDetector(
            onTap: () => _removeImage(index),
            child: CircleAvatar(
              radius: 10.r,
              backgroundColor: Colors.black.withValues(alpha: 0.7),
              child: Icon(Icons.close, size: 12.r, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildViewImageCell(String imagePath) {
    return GestureDetector(
      onTap: () => _showImageFullscreen(imagePath),
      child: _imageWidget(imagePath),
    );
  }

  Widget _imageWidget(String imagePath) {
    final isFile = imagePath.startsWith('/');
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: isFile
          ? Image.file(
              File(imagePath),
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            )
          : Image.asset(
              imagePath,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
    );
  }

  // ─── Helpers ─────────────────────────────────────────────────

  Widget _emptyState() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 40.h),
      child: Center(
        child: Text(
          'No previous work to display',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16.sp,
            color: Colors.grey[600],
          ),
        ),
      ),
    );
  }

  void _showImageFullscreen(String imagePath) {
    final isFile = imagePath.startsWith('/');
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.r),
          child: isFile ? Image.file(File(imagePath)) : Image.asset(imagePath),
        ),
      ),
    );
  }
}
