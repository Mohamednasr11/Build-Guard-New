import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_svg/svg.dart';

import '../../../citizen_profile/presentation/cubit/profile_cubit.dart';

class WelcomeBar extends StatefulWidget {
  const WelcomeBar({super.key, required this.color, this.eng});

  final Color color;
  final String? eng;

  @override
  State<WelcomeBar> createState() => _WelcomeBarState();
}

class _WelcomeBarState extends State<WelcomeBar> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<ProfileCubit>();
    if (cubit.state is! ProfileSuccess) {
      cubit.getProfile();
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
            String fullName = '...';
            if (state is ProfileSuccess) {
              fullName = state.user.fullName ?? state.user.fullName ?? 'Guest';
            } else if (state is ProfileUpdating) {
              fullName = state.user.fullName ?? '...';
            } else if (state is ProfileUpdated) {
              fullName = state.user.fullName ?? '...';
            }

            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Welcome',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xff1A202C),
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "${widget.eng != null ? '${widget.eng}. ' : ''}$fullName",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: widget.color,
                          fontFamily: 'Poppins',
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                // ... rest of the code
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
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
                      width: 25,
                      height: 25,

                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
