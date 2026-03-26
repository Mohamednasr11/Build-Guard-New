// lib/feature/auth/logout/presentation/cubit/logout_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/models/message_response.dart';
import '../../../../core/network_service/api_result.dart';
import '../data/repo.dart';
part 'logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  final LogoutRepo _repo;
  LogoutCubit(this._repo) : super(LogoutInitial());

  Future<void> logout() async {
    emit(LogoutLoading());
    final result = await _repo.logout();
    result.when(
      success: (response) => emit(LogoutSuccess(response)),
      failure: (error) => emit(
        LogoutFailure(error.apiErrorModel.message ?? 'Logout failed'),
      ),
    );
  }
}