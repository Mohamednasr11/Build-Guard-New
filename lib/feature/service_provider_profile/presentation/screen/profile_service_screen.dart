import 'dart:convert';
import 'package:build_guard/feature/service_provider_profile/viewmodel/profile_view_model.dart'
    hide PreviousWorkTab, ReviewsTab, AboutTab;
import 'package:build_guard/feature/service_provider_profile/presentation/widgets/sliver_app_bar_delegate.dart';
import 'package:build_guard/feature/booking_role/presentation/cubit/booking_role_cubit.dart';
import 'package:build_guard/feature/booking_role/presentation/cubit/booking_role_state.dart';
import 'package:build_guard/core/storage/secure_storage_service.dart';
import 'package:build_guard/feature/service_provider_Home/models/service.dart';
import 'package:build_guard/feature/auth/login/login_cubit/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constant/images_const.dart';
import '../../../provider/provider_profile/database/provider_database.dart';
import '../widgets/header_section.dart';
import '../widgets/tab_bar_section.dart';
import '../widgets/about_tab.dart';
import '../widgets/previous_work_tab.dart';
import '../widgets/reviews_tab.dart';
import '../widgets/actions_buttons.dart';

class ProfileProviderScreen extends StatefulWidget {
  final Provider? provider;

  const ProfileProviderScreen({super.key, this.provider});

  const ProfileProviderScreen.fromHome({super.key}) : provider = null;

  const ProfileProviderScreen.fromProvider({super.key, required this.provider});

  @override
  State<ProfileProviderScreen> createState() => _ProfileProviderScreenState();
}

class _ProfileProviderScreenState extends State<ProfileProviderScreen>
    with SingleTickerProviderStateMixin {
  ProfileViewModel? _viewModel;
  late final TabController _tabController;

  bool _isLoading = true;
  String? _storedRole;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    _loadRole();
    _loadData();
  }

  Future<void> _loadRole() async {
    final role = await SecureStorageService.getRole();
    if (mounted) {
      setState(() {
        _storedRole = role;
      });
    }
  }

  Future<void> _loadData() async {
    if (widget.provider != null) {
      setState(() {
        _viewModel = ProfileViewModel.fromProvider(widget.provider!);
        _isLoading = false;
      });
      return;
    }

    final dbData = await DatabaseHelper.instance.getProviderById(1);

    if (dbData != null) {
      List<String> userSkills = [];
      if (dbData['skills'] != null) {
        userSkills = List<String>.from(jsonDecode(dbData['skills']));
      }

      List<String> previousWork = [];
      if (dbData['previous_work'] != null) {
        previousWork = List<String>.from(jsonDecode(dbData['previous_work']));
      }

      Provider dbProvider = Provider.fromProfileModel(
        id: dbData['id'].toString(),
        name: dbData['name'],
        profession: "Structural Integrity",
        rating: 4.5,
        location: 'Giza',
        countReview: 120,
        imageUrl: dbData['image'] ?? AppImages.providerImage,
        isAvailable: true,
        isVerified: true,
      );

      setState(() {
        _viewModel = ProfileViewModel.fromProvider(
          dbProvider,
          customAbout: dbData['bio'],
          customSkills: userSkills.isNotEmpty ? userSkills : null,
          customPreviousWorkImages: previousWork.isNotEmpty
              ? previousWork
              : null,
        );
        _isLoading = false;
      });
    } else {
      setState(() {
        _viewModel = ProfileViewModel.mock();
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading || _viewModel == null) {
      return const Scaffold(
        backgroundColor: Color(0xFFe0e0e0),
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF003F6B)),
        ),
      );
    }

    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, loginState) {
        final String? userRole = loginState is LoginSuccess
            ? loginState.authResponse.user?.role
            : _storedRole;

        return Scaffold(
          backgroundColor: const Color(0xFFe0e0e0),
          bottomNavigationBar: BlocBuilder<BookingRoleCubit, BookingRoleState>(
            builder: (context, bookingState) {
              final hasBooking = _viewModel!.provider.id.isNotEmpty &&
                  bookingState.hasActiveBookingWith(_viewModel!.provider.id);

              return ActionButtons(
                onBookNow: () => _viewModel!.bookNow(context),
                onChat: () => _viewModel!
                    .startChat(context, hasActiveBooking: hasBooking),
                isProviderAvailable: _viewModel!.isAvailable,
                hasActiveBooking: hasBooking,
              );
            },
          ),
          body: NestedScrollView(
            physics: const ClampingScrollPhysics(),
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              SliverToBoxAdapter(
                child: HeaderSection(
                  userRole: userRole,
                  viewModel: _viewModel!,
                  onEditReturn: () {
                    setState(() {
                      _isLoading = true;
                    });
                    _loadData();
                  },
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: SliverAppBarDelegate(
                  tabBar: TabBarSection(tabController: _tabController),
                ),
              ),
            ],
            body: TabBarView(
              controller: _tabController,
              children: [
                AboutTab(
                  aboutText: _viewModel!.aboutText,
                  skills: _viewModel!.skills,
                ),
                PreviousWorkTab(
                  userRole: userRole,
                  onSaved: () => _loadData(),
                  providerId: _viewModel!.provider.id,
                  previousWork: _viewModel!.previousWorkProfileProvider,
                ),
                ReviewsTab(reviews: _viewModel!.reviewsProfileProvider),
              ],
            ),
          ),
        );
      },
    );  }
}