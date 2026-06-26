import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/core/storage/secure_storage_service.dart';
import 'package:build_guard/feature/provider/provider_profile/data/model/provider_entity.dart';
import 'package:build_guard/feature/provider/provider_profile/presentation/cubit/provider_cubit.dart';
import 'package:build_guard/feature/provider/provider_profile/presentation/cubit/provider_state.dart';
import 'package:build_guard/feature/service_provider_profile/viewmodel/profile_view_model.dart'
    hide PreviousWorkTab, ReviewsTab, AboutTab;
import 'package:build_guard/feature/service_provider_profile/presentation/widgets/sliver_app_bar_delegate.dart';
import 'package:build_guard/feature/booking_role/presentation/cubit/booking_role_cubit.dart';
import 'package:build_guard/feature/booking_role/presentation/cubit/booking_role_state.dart';
import 'package:build_guard/feature/service_provider_Home/models/service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/header_section.dart';
import '../widgets/tab_bar_section.dart';
import '../widgets/about_tab.dart';
import '../widgets/previous_work_tab.dart';
import '../widgets/reviews_tab.dart';
import '../widgets/actions_buttons.dart';

class ProfileProviderScreen extends StatefulWidget {
  final Provider? provider;
  final bool isOwnProfile;

  const ProfileProviderScreen({
    super.key,
    this.provider,
    this.isOwnProfile = false,
  });

  const ProfileProviderScreen.fromHome({super.key})
      : provider = null,
        isOwnProfile = true;

  const ProfileProviderScreen.fromProvider({
    super.key,
    required this.provider,
  }) : isOwnProfile = false;

  @override
  State<ProfileProviderScreen> createState() => _ProfileProviderScreenState();
}

class _ProfileProviderScreenState extends State<ProfileProviderScreen>
    with SingleTickerProviderStateMixin {
  ProfileViewModel? _viewModel;
  late final TabController _tabController;
  ProviderEntity? _ownProviderEntity;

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

    if (widget.provider == null) {
      _loadOwnProfile();
    } else {
      _viewModel = ProfileViewModel.fromProvider(widget.provider!);
    }
  }


  Future<void> _loadOwnProfile() async {
    final email = await SecureStorageService.getEmail();
    if (mounted && email != null) {
      context.read<ProviderCubit>().fetchProviderByEmail(email);
    }
  }

  ProfileViewModel _convertToViewModel(ProviderEntity entity, String providerId) {
    final ownProvider = Provider.fromProfileModel(
      id: providerId,
      name: entity.name,
      profession: entity.profession ?? 'Engineer',
      rating: 4.5,
      location: 'Egypt',
      countReview: 120,
      imageUrl: entity.image ?? AppImages.providerImage,
      isAvailable: true,
      isVerified: true,
    );

    return ProfileViewModel.fromProvider(
      ownProvider,
      customAbout: entity.bio ?? entity.about,
      customSkills: entity.skills ?? [],
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.provider != null) {
      _viewModel = ProfileViewModel.fromProvider(widget.provider!);
      return _buildContent();
    }

    return BlocConsumer<ProviderCubit, ProviderState>(
      listener: (context, state) async {
        if (state is ProviderSingleLoaded) {
          _ownProviderEntity = state.provider;
          final providerId = await SecureStorageService.getUserId() ?? state.provider.id.toString();
          _viewModel = _convertToViewModel(state.provider, providerId);
          setState(() {});
        }
      },
      builder: (context, state) {
        if (state is ProviderLoading || _viewModel == null) {
          return const Scaffold(
            backgroundColor: Color(0xFFe0e0e0),
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return _buildContent(context: context);
      },
    );
  }

  Widget _buildContent({BuildContext? context}) {
    final scaffoldContext = context ?? this.context;
    return Scaffold(
      backgroundColor: const Color(0xFFe0e0e0),
      appBar: widget.isOwnProfile
          ? AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              actions: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Color(0xFF013958)),
                  onPressed: () async {
                    final result = await Navigator.pushNamed(
                      scaffoldContext,
                      AppRoute.editProviderProfile,
                    );
                    if (result == true) {
                      _loadOwnProfile();
                    }
                  },
                ),
              ],
            )
          : null,
      bottomNavigationBar: BlocBuilder<BookingRoleCubit, BookingRoleState>(
        builder: (context, bookingState) {
          final hasBooking = _viewModel!.provider.id.isNotEmpty &&
              bookingState.hasActiveBookingWith(_viewModel!.provider.id);

          return FutureBuilder<String?>(
            future: SecureStorageService.getRole(),
            builder: (context, snapshot) {
              final userRole = snapshot.data;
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
          );
        },
      ),
      body: NestedScrollView(
        physics: const ClampingScrollPhysics(),
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(
            child: FutureBuilder<String?>(
              future: SecureStorageService.getRole(),
              builder: (context, snapshot) {
                return HeaderSection(
                  viewModel: _viewModel!,
                  userRole: snapshot.data,
                );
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
              previousWork: _viewModel!.previousWorkProfileProvider,
            ),
            ReviewsTab(reviews: _viewModel!.reviewsProfileProvider),
          ],
        ),
      ),
    );
  }
}
