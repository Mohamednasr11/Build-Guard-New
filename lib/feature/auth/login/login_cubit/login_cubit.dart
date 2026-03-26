import 'package:build_guard/core/network_service/api_result.dart';
import 'package:build_guard/feature/auth/login/data/repo/login_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/model/login_request_body.dart';
import '../data/model/login_response_body.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  static LoginCubit get(BuildContext context) =>
      BlocProvider.of<LoginCubit>(context);

  LoginCubit(LoginRepo loginRepo)
    : _loginRepo = loginRepo,
      super(LoginInitial());
  final LoginRepo _loginRepo;

  Future<void> logIn({required String email, required String password}) async {
    emit(LoginLoading());
    final result = await _loginRepo.logIn(
      LoginRequestBody(email: email, password: password),
    );
    result.when(
      success: (response) {
        emit(LoginSuccess(response));
      },
      failure: (errorHandler) {
        emit(LoginFailure(errorHandler.apiErrorModel.message!));
      },
    );
  }
}
