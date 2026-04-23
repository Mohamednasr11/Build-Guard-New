import 'package:build_guard/core/network_service/api_result.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/models/provider_response.dart';
import '../../data/model/provider_request_body.dart';
import '../../data/repo/provider_repo.dart';

part 'provider_home_state.dart';

class ProviderHomeCubit extends Cubit<ProviderHomeState> {
  static ProviderHomeCubit get(BuildContext context) =>
      BlocProvider.of<ProviderHomeCubit>(context);

  ProviderHomeCubit(this._providerRepo) : super(ProviderHomeInitial());
  final ProviderRepo _providerRepo;

  Future<void> createProviderAccount({
    int providerType = 1,
    String? businessName,
    String? description,
    int? yearsOfExperience,
  }) async {
    emit(ProviderHomeLoading());

    final result = await _providerRepo.createProviderAccount(
      ProviderRequestBody(
        providerType: providerType,
        businessName: businessName,
        description: description,
        yearsOfExperience: yearsOfExperience,
        servicesOffered: [],
        certifications: [],
        coverageAreas: [],
      ),
    );

    result.when(
      success: (response) => emit(ProviderHomeSuccess(response)),
      failure: (errorHandler) => emit(
        ProviderHomeFailure(
          errorHandler.apiErrorModel.message ?? 'Unknown error',
        ),
      ),
    );
  }
}
