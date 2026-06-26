import 'package:build_guard/core/network_service/api_services.dart';
import 'package:build_guard/core/network_service/dio_factory.dart';
import 'package:build_guard/core/theme/ThemeProvider.dart';
import 'package:build_guard/feature/auth/SignUp/data/repo/sign_up_repo.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/sign_up_cubit/sign_up_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../feature/AiAnalysis/data/ai_analysis_datasource.dart';
import '../../feature/AiAnalysis/data/repo/ai_analysis_repo.dart';
import '../../feature/AiAnalysis/logic/cubit/ai_analysis_cubit.dart';
import '../../feature/auth/login/data/repo/login_repo.dart';
import '../../feature/auth/login/login_cubit/login_cubit.dart';
import '../../feature/auth/logout/cubit/logout_cubit.dart';
import '../../feature/auth/logout/data/repo.dart';
import '../../feature/citizen_profile/data/repos/profile_repo.dart';
import '../../feature/citizen_profile/presentation/cubit/profile_cubit.dart';
import '../../feature/provider/home/data/repo/provider_repo.dart';
import '../../feature/provider/provider_profile/data/repo/provider_repo.dart' as profile_provider_repo;
import '../../feature/provider/provider_profile/presentation/cubit/provider_cubit.dart';
import '../../feature/provider/provider_profile/database/provider_database.dart';
import '../../feature/reports/data/repo/report_repo.dart';
import '../../feature/reports/presentation/cubit/report_library_cubit.dart';

final getIt = GetIt.instance;

class ServiceLocator {
  static void init() {
    /// Dio Settings Logger
    getIt.registerLazySingleton<Dio>(() => DioFactory.getDio());

    /// Api Services
    getIt.registerLazySingleton<ApiServices>(() => ApiServices(getIt<Dio>()));

    /// Repos
    getIt.registerLazySingleton<SignUpRepo>(
      () => SignUpRepo(getIt<ApiServices>()),
    );
    // Existing ProviderRepo (from provider/home)
    getIt.registerLazySingleton<ProviderRepo>(
      () => ProviderRepo(getIt<ApiServices>()),
    );
    // New ProviderRepo (for provider_profile) - using the prefix
    getIt.registerLazySingleton<profile_provider_repo.ProviderRepo>(
      () => profile_provider_repo.ProviderRepo(DatabaseHelper.instance),
    );
    getIt.registerLazySingleton<LoginRepo>(
      () => LoginRepo(getIt<ApiServices>()),
    );
    getIt.registerLazySingleton<ReportRepo>(() => ReportRepo());
    getIt.registerLazySingleton<LogoutRepo>(
      () => LogoutRepo(getIt<ApiServices>()),
    );
    getIt.registerLazySingleton<ProfileRepo>(
      () => ProfileRepo(getIt<ApiServices>()),
    );
    getIt.registerLazySingleton<AiAnalysisDatasource>(() => AiAnalysisDatasource());
    getIt.registerLazySingleton<AiAnalysisRepository>(
      () => AiAnalysisRepository(getIt<AiAnalysisDatasource>()),
    );


    /// Cubits
    getIt.registerFactory<SignUpCubit>(() => SignUpCubit(getIt<SignUpRepo>()));
    getIt.registerFactory<ThemeCubit>(() => ThemeCubit());
    getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt<LoginRepo>()));
    getIt.registerFactory<ProfileCubit>(() => ProfileCubit(getIt<ProfileRepo>()));
    getIt.registerFactory<ProviderCubit>(() => ProviderCubit(getIt<profile_provider_repo.ProviderRepo>()));
    getIt.registerFactory<LogoutCubit>(() => LogoutCubit(getIt<LogoutRepo>()));
    getIt.registerFactory<ReportLibraryCubit>(
      () => ReportLibraryCubit(getIt<ReportRepo>()),
    );
    getIt.registerFactory<AiAnalysisCubit>(
      () => AiAnalysisCubit(getIt<AiAnalysisRepository>()),
    );
  }
}
