import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/RequestsProvider/data/repository/home_repo_impl.dart';
import 'package:build_guard/feature/RequestsProvider/presentation/view/widgets/CustomAppBar.dart';

import 'package:build_guard/feature/RequestsProvider/presentation/view/widgets/request_card.dart';
import 'package:build_guard/feature/RequestsProvider/presentation/view/widgets/tab_button.dart';
import 'package:build_guard/feature/RequestsProvider/presentation/view_model/cubit/my_requests_cubit.dart';
import 'package:build_guard/feature/RequestsProvider/presentation/view_model/cubit/my_requests_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'request_detail_screen.dart';

class MyRequestsScreen extends StatelessWidget {
  const MyRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          MyRequestsCubit(repository: HomeRepoImpl())..loadRequests(),
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        child: Scaffold(
          backgroundColor: AppColors.backgroundColor,
          body: SafeArea(
            top: false,
            child: Column(
              children: const [
                CustomAppBar(),
                Expanded(child: _MyRequestsView()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MyRequestsView extends StatelessWidget {
  const _MyRequestsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyRequestsCubit, MyRequestsState>(
      builder: (context, state) {
        if (state is MyRequestsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is MyRequestsError) {
          return Center(child: Text(state.message ?? '??? ???'));
        }

        final cubit = context.read<MyRequestsCubit>();
        final requests = cubit.filteredRequests;

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Expanded(
                    child: TabButton(
                      title: 'Active',
                      isSelected: state.selectedTab == MyRequestsTab.active,
                      onTap: () => cubit.changeTab(MyRequestsTab.active),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TabButton(
                      title: 'History',
                      isSelected: state.selectedTab == MyRequestsTab.history,
                      onTap: () => cubit.changeTab(MyRequestsTab.history),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: requests.isEmpty
                  ? Center(
                      child: Text(
                        state.selectedTab == MyRequestsTab.active
                            ? '?? ???? ????? ???? ?????'
                            : '?? ???? ????? ?????? ?? ???????',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: requests.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final request = requests[index];
                        return RequestCard(
                          request: request,
                          onViewReport: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    RequestDetailScreen(request: request),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
