import 'package:equatable/equatable.dart';

import '../../../data/model/request_model.dart';

enum MyRequestsTab { active, history }

abstract class MyRequestsState extends Equatable {
  final List<RequestModel> requests;
  final MyRequestsTab selectedTab;
  final String? message;

  const MyRequestsState({
    this.requests = const [],
    this.selectedTab = MyRequestsTab.active,
    this.message,
  });

  @override
  List<Object?> get props => [requests, selectedTab, message];
}

class MyRequestsLoading extends MyRequestsState {
  const MyRequestsLoading({MyRequestsTab selectedTab = MyRequestsTab.active})
    : super(selectedTab: selectedTab);
}

class MyRequestsSuccess extends MyRequestsState {
  const MyRequestsSuccess({
    required List<RequestModel> requests,
    MyRequestsTab selectedTab = MyRequestsTab.active,
  }) : super(requests: requests, selectedTab: selectedTab);
}

class MyRequestsError extends MyRequestsState {
  const MyRequestsError({
    required String message,
    MyRequestsTab selectedTab = MyRequestsTab.active,
  }) : super(selectedTab: selectedTab, message: message);
}
