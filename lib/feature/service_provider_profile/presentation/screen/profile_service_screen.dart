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

    if (widget.provider != null) {
      _viewModel = ProfileViewModel.fromProvider(widget.provider!);
      _isLoading = false;
    } else {
      _loadData();
    }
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
    try {
      // 1. Try to get the current user's email from secure storage
      final currentUserEmail = await SecureStorageService.getEmail();
      
      Map<String, dynamic>? dbData;
      
      if (currentUserEmail != null) {
        final db = await DatabaseHelper.instance.database;
        final results = await db.query(
          'providers',
          where: 'email = ?',
          whereArgs: [currentUserEmail],
        );
        if (results.isNotEmpty) {
          dbData = results.first;
        }
      }

      // 2. Fallback to ID 1 if current user not found (for backwards compatibility/demo)
      dbData ??= await DatabaseHelper.instance.getProviderById(1);

      final data = dbData;
      if (data != null) {
        List<String> userSkills = [];
        try {
          if (data['skills'] != null) {
            userSkills = List<String>.from(jsonDecode(data['skills']));
          }
        } catch (e) {
          debugPrint('Error decoding skills: $e');
        }

        List<String> previousWork = [];
        try {
          if (data['previous_work'] != null) {
            previousWork = List<String>.from(jsonDecode(data['previous_work']));
          }
        } catch (e) {
          debugPrint('Error decoding previous work: $e');
        }

        Provider dbProvider = Provider.fromProfileModel(
          id: data['id'].toString(),
          name: data['name'],
          profession: data['profession'] ?? "Structural Integrity",
          rating: 4.5,
          location: 'Giza',
          countReview: 120,
          imageUrl: data['image'] ?? AppImages.providerImage,
          isAvailable: true,
          isVerified: true,
        );

        if (mounted) {
          setState(() {
            _viewModel = ProfileViewModel.fromProvider(
              dbProvider,
              customAbout: data['bio'],
              customSkills: userSkills.isNotEmpty ? userSkills : null,
              customPreviousWorkImages: previousWork.isNotEmpty ? previousWork : null,
            );
            _isLoading = false;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _viewModel = ProfileViewModel.mock();
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      debugPrint('Error loading profile data: $e');
      if (mounted) {
        setState(() {
          _viewModel = ProfileViewModel.mock();
          _isLoading = false;
        });
      }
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
                userRole: userRole,
                onBookNow: () => _viewModel!.bookNow(context),
                onChat: () => _viewModel!.startChat(
                  context,
                  hasActiveBooking: hasBooking || userRole == 'ENGINEER',
                ),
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