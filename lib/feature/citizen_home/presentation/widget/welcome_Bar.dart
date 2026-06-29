import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/core/storage/secure_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../citizen_profile/presentation/cubit/profile_cubit.dart';

class WelcomeBar extends StatefulWidget {
  const WelcomeBar({super.key, required this.color, this.eng});

  final Color color;
  final String? eng;

  @override
  State<WelcomeBar> createState() => _WelcomeBarState();
}

class _WelcomeBarState extends State<WelcomeBar> {
  String? _cachedName;
  String? _cachedImage;

  @override
  void initState() {
    super.initState();
    _loadCachedData();
    final cubit = context.read<ProfileCubit>();
    if (cubit.state is! ProfileSuccess) {
      cubit.getProfile();
    }
  }

  Future<void> _loadCachedData() async {
    final name = await SecureStorageService.getFullName();
    final image = await SecureStorageService.getProfileImage();
    if (mounted) {
      setState(() {
        _cachedName = name;
        _cachedImage = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double barWidth = screenWidth > 375 ? 343 : screenWidth * 0.9;

    return Center(
      child: SizedBox(
        width: barWidth,
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            String fullName = _cachedName ?? 'User Name';
            String? imagePath = _cachedImage;
            bool isLoading = state is ProfileLoading && _cachedName == null;

            if (state is ProfileSuccess) {
              fullName = state.user.fullName ?? 'Guest';
              imagePath = state.user.image;
              isLoading = false;
            } else if (state is ProfileUpdating) {
              fullName = state.user.fullName ?? _cachedName ?? '...';
              imagePath = state.user.image ?? _cachedImage;
              isLoading = true;
            } else if (state is ProfileUpdated) {
              fullName = state.user.fullName ?? _cachedName ?? '...';
              imagePath = state.user.image ?? _cachedImage;
              isLoading = false;
            }

            return Skeletonizer(
              enabled: isLoading,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      _buildAvatar(imagePath),
                      const SizedBox(width: 12),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Welcome',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xff718096),
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            "${widget.eng != null ? '${widget.eng}. ' : ''}$fullName",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: widget.color,
                              fontFamily: 'Poppins',
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              spreadRadius: 1,
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.pushNamed(context, AppRoute.chatListScreen);
                          },
                          padding: EdgeInsets.zero,
                          icon: const Icon(
                            Icons.chat_bubble_outline,
                            size: 24,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              spreadRadius: 1,
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.pushNamed(context, AppRoute.notifications);
                          },
                          padding: EdgeInsets.zero,
                          icon: SvgPicture.asset(
                            'assets/icon/notification.svg',
                            width: 24,
                            height: 24,
                            colorFilter: const ColorFilter.mode(
                              AppColors.primaryColor,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAvatar(String? imagePath) {
    ImageProvider? imageProvider;
    if (imagePath != null && imagePath.isNotEmpty) {
      if (imagePath.startsWith('http')) {
        // نستخدم التوقيت الحالي لكسر الكاش وضمان تحديث الصورة فوراً
        imageProvider = NetworkImage(
          "$imagePath?v=${DateTime.now().millisecondsSinceEpoch}",
        );
      } else if (imagePath.startsWith('/') || imagePath.startsWith('C:')) {
        imageProvider = FileImage(File(imagePath));
      } else if (imagePath.length > 100) {
        // Assume Base64 string from Backend
        try {
          final bytes = base64Decode(imagePath);
          imageProvider = MemoryImage(bytes);
        } catch (e) {
          debugPrint('Base64 avatar error: $e');
        }
      }
    }
    imageProvider ??= const AssetImage(AppImages.providerImage);

    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: CircleAvatar(
        radius: 20,
        backgroundColor: Colors.grey[200],
        backgroundImage: imageProvider,
      ),
    );
  }
}
