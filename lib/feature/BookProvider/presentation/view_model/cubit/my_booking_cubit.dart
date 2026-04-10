import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/model/request_model.dart';
import '../../../data/repository/home_repo.dart';
import '../../../data/repository/home_repo_impl.dart';
import 'my_booking_state.dart';

class MyRequestsCubit extends Cubit<MyRequestsState> {
  final HomeRepo _repository;

  MyRequestsCubit({HomeRepo? repository})
    : _repository = repository ?? HomeRepoImpl(),
      super(const MyRequestsLoading());

  Future<void> loadRequests() async {
    emit(const MyRequestsLoading());
    try {
      final allRequests = await _repository.fetchRequests();
      emit(
        MyRequestsSuccess(
          requests: allRequests,
          selectedTab: state.selectedTab,
        ),
      );
    } catch (e) {
      emit(MyRequestsError(message: ' Failed to load requests'));
    }
  }

  void changeTab(MyRequestsTab tab) {
    if (state.selectedTab == tab) return;

    final currentRequests = state.requests;

    emit(MyRequestsSuccess(requests: currentRequests, selectedTab: tab));
  }

  List<RequestModel> get filteredRequests {
    if (state is MyRequestsSuccess || state is MyRequestsLoading) {
      final reqs = state.requests;
      if (state.selectedTab == MyRequestsTab.active) {
        return reqs
            .where((r) => r.status.toLowerCase() != 'cancelled')
            .toList();
      } else {
        return reqs
            .where((r) => r.status.toLowerCase() == 'cancelled')
            .toList();
      }
    }
    return [];
  }
}
