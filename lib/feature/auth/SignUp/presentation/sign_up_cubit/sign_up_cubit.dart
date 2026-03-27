import 'package:build_guard/core/models/auth_response.dart';
import 'package:build_guard/core/network_service/api_result.dart';
import 'package:build_guard/feature/auth/SignUp/data/repo/sign_up_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/storage/secure_storage_service.dart';
import '../../data/model/sign_up_request_body.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  static SignUpCubit get(BuildContext context) =>
      BlocProvider.of<SignUpCubit>(context);

  SignUpCubit(SignUpRepo signUpRepo)
    : _signUpRepo = signUpRepo,
      super(SignUpInitial());
  final SignUpRepo _signUpRepo;

  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    emit(SignUpLoading());
    final result = await _signUpRepo.signUp(
      SignUpRequestBody(
        fullName: fullName,
        email: email,
        password: password,
      ),
    );
    result.when(
      success: (response) async {
        if (response.token != null && response.userId != null) {
          await SecureStorageService.saveAutData(
            token: response.token!,
            userId: response.userId!,
            fullName: response.fullName??'',
            email: response.email??'',
          );
          emit(SignUpSuccess(response));
        }
      },
      failure: (errorHandler) {
        emit(
          SignUpFailure(errorHandler.apiErrorModel.message ?? 'Unknown Error'),
        );
      },
    );
  }
}
