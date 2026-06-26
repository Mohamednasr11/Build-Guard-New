import 'package:build_guard/feature/service_provider_profile/presentation/screen/profile_service_screen.dart';
import 'package:build_guard/feature/service_provider_Home/bloc/search_bloc.dart';
import 'package:build_guard/feature/service_provider_Home/bloc/search_event.dart';
import 'package:build_guard/feature/service_provider_Home/bloc/search_state.dart';
import 'package:build_guard/feature/service_provider_Home/viewmodels/service_view_model.dart';
import 'package:build_guard/feature/service_provider_Home/viewmodels/service_list_view_model.dart';
import 'package:build_guard/feature/service_provider_Home/views/widgets/service_card.dart';
import 'package:build_guard/feature/service_provider_Home/views/widgets/search_custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/routes/route.dart';

class ProviderHomeScreen extends StatefulWidget {
  const ProviderHomeScreen({super.key});

  @override
  State<ProviderHomeScreen> createState() => _ProviderHomeScreenState();
}

class _ProviderHomeScreenState extends State<ProviderHomeScreen> {
  final ProvidersListViewModel _viewModel = ProvidersListViewModel();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await _viewModel.loadProviders();
    if (mounted) {
      context.read<SearchBloc>().add(
        LoadProviders(_viewModel.getAllProviders()),
      );
    }
  }

  Future<void> _navigateToAddProvider() async {
    final result = await Navigator.pushNamed(context, AppRoute.addProviderScreen);
    if (result == true || result == null) {
      _loadData();
    }
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffe0e0e0),
      body: Column(
        children: [
          // Custom AppBar
          const CustomSearchAppBar(),

          Expanded(
            child: BlocBuilder<SearchBloc, SearchState>(
              builder: (context, state) {
                if (state is SearchLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is SearchErrorState) {
                  return Center(child: Text('Error: ${state.message}'));
                }

                if (state is SearchSuccessState) {
                  final providers = state.providers;

                  if (providers.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off, size: 64, color: Colors.grey),
                          SizedBox(height: 16),
                          Text(
                            'No providers found',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ],
                      ),
                    );
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 80),
                    itemCount: providers.length,
                    itemBuilder: (context, index) {
                      return ProviderCard(
                        viewModel: ProviderViewModel(providers[index]),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProfileProviderScreen.fromProvider(
                                    provider: providers[index],
                                  ),
                            ),
                          );
                        },
                      );
                    },
                  );
                }

                // Initial state
                return const Center(child: Text('Start searching...'));
              },
            ),
          ),
        ],
      ),
    );
  }
}
