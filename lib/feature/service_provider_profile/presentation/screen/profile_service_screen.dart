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

  const ProfileProviderScreen({super.key, this.provider});

  const ProfileProviderScreen.fromHome({super.key}) : provider = null;

  const ProfileProviderScreen.fromProvider({super.key, required this.provider});

  @override
  State<ProfileProviderScreen> createState() => _ProfileProviderScreenState();
}

class _ProfileProviderScreenState extends State<ProfileProviderScreen>
    with SingleTickerProviderStateMixin {
  late final ProfileViewModel _viewModel;
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();

    if (widget.provider != null) {
      _viewModel = ProfileViewModel.fromProvider(widget.provider!);
    } else {
      _viewModel = ProfileViewModel.mock();
    }

    _tabController = TabController(length: 3, vsync: this);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFe0e0e0),
      bottomNavigationBar: BlocBuilder<BookingRoleCubit, BookingRoleState>(
        builder: (context, bookingState) {
          final hasBooking = _viewModel.provider.id.isNotEmpty &&
              bookingState.hasActiveBookingWith(_viewModel.provider.id);

          return ActionButtons(
            onBookNow: () => _viewModel.bookNow(context),
            onChat: () =>
                _viewModel.startChat(context, hasActiveBooking: hasBooking),
            isProviderAvailable: _viewModel.isAvailable,
            hasActiveBooking: hasBooking,
          );
        },
      ),
      body: NestedScrollView(
        physics: const ClampingScrollPhysics(),
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(child: HeaderSection(viewModel: _viewModel)),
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
              aboutText: _viewModel.aboutText,
              skills: _viewModel.skills,
            ),
            PreviousWorkTab(
              previousWork: _viewModel.previousWorkProfileProvider,
            ),
            ReviewsTab(reviews: _viewModel.reviewsProfileProvider),
          ],
        ),
      ),
    );
  }
}
