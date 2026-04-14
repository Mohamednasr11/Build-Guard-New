import 'package:build_guard/core/models/auth_response.dart';
import 'package:build_guard/core/network_service/api_result.dart';
import 'package:build_guard/feature/auth/SignUp/data/repo/sign_up_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/sign_up_request_body.dart';

part 'sign_up_state.dart';
enum UserRole {user,provider,government}
class SignUpCubit extends Cubit<SignUpState> {
  static SignUpCubit get(BuildContext context) =>
      BlocProvider.of<SignUpCubit>(context);

  SignUpCubit(this._signUpRepo)
      : super(SignUpInitial());

  final SignUpRepo _signUpRepo;

  UserRole selectedRole = UserRole.user;

  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
    required UserRole selectedRole,
  }) async {
    emit(SignUpLoading());
    
    final roleValue = selectedRole == UserRole.user ? 0 : (selectedRole == UserRole.provider ? 1 : 2);
    debugPrint('--- [SignUpCubit] selectedRole: $selectedRole, roleValue: $roleValue ---');

    if (selectedRole == UserRole.user || selectedRole == UserRole.provider || selectedRole == UserRole.government) {
      final requestBody = SignUpRequestBody(
          fullName: fullName,
          email: email,
          password: password,
          role: roleValue,
        );
      debugPrint('--- [SignUpCubit] Request Body JSON: ${requestBody.toJson()} ---');

      final result = await _signUpRepo.signUp(requestBody);

      result.when(
        success: (response) async {
          // Note: After success, we might not have a token yet if the flow requires login
          // or the API might return it directly. 
          // The user wants to go to Login screen next.
          emit(SignUpSuccess(response));
        },
        failure: (errorHandler) {
          emit(SignUpFailure(
              errorHandler.apiErrorModel.message ?? 'Unknown Error'));
        },
      );
    }
  }
}
