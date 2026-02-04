import 'package:build_guard/feature/Profileprovider/viewmodel/profile_view_model.dart' hide PreviousWorkTab, ReviewsTab, AboutTab;
import 'package:build_guard/feature/providerHome/models/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/header_section.dart';
import '../widgets/tab_bar_section.dart';
import '../widgets/about_tab.dart';
import '../widgets/previous_work_tab.dart';
import '../widgets/reviews_tab.dart';
import '../widgets/actions_buttons.dart';

class ProfileProviderScreen extends StatefulWidget {
  final Provider? provider;

  const ProfileProviderScreen({
    super.key,
    this.provider,
  });

  const ProfileProviderScreen.fromHome({
    super.key,
  }) : provider = null;

  const ProfileProviderScreen.fromProvider({
    super.key,
    required this.provider,
  });
  @override
  State<ProfileProviderScreen> createState() => _ProfileProviderScreenState();
}

class _ProfileProviderScreenState extends State<ProfileProviderScreen>
    with SingleTickerProviderStateMixin {
  late final ProfileViewModel _viewModel;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    // ✅ إنشاء ViewModel من Provider data أو mock
    if (widget.provider != null) {
      _viewModel = ProfileViewModel.fromProvider(widget.provider!);
    } else {
      _viewModel = ProfileViewModel.mock();
    }

    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_onTabChanged);

    // Set status bar to transparent
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    setState(() {
      _viewModel.changeTab(_tabController.index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffe0e0e0),
      body: Column(
        children: [
          // Header Section Widget
          HeaderSection(
            viewModel: _viewModel,
          ),

          // Tab Bar Widget
          TabBarSection(
            tabController: _tabController,
          ),

          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // About Tab Widget
                AboutTab(
                  aboutText: _viewModel.aboutText,
                  skills: _viewModel.skills,
                ),

                // Previous Work Tab Widget
                PreviousWorkTab(
                  previousWork: _viewModel.previousWorkProfileProvider,
                ),

                // Reviews Tab Widget
                ReviewsTab(
                  reviews: _viewModel.reviewsProfileProvider,
                ),
              ],
            ),
          ),

          // Action Buttons Widget
          ActionButtons(
            onBookNow: () => _viewModel.bookNow(context),
            onChat: () => _viewModel.startChat(context),
            isProviderAvailable: _viewModel.isAvailable,
          ),
        ],
      ),
    );
  }
}