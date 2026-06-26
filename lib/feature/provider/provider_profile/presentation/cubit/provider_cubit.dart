import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:build_guard/feature/provider/provider_profile/data/repo/provider_repo.dart';
import 'package:build_guard/feature/provider/provider_profile/data/model/provider_entity.dart';
import 'package:build_guard/feature/provider/provider_profile/presentation/cubit/provider_state.dart';

class ProviderCubit extends Cubit<ProviderState> {
  final ProviderRepo _providerRepo;

  ProviderCubit(this._providerRepo) : super(ProviderInitial());

  // جلب جميع المهندسين
  Future<void> fetchAllProviders() async {
    emit(ProviderLoading());
    try {
      final providers = await _providerRepo.getAllProviders();
      emit(ProviderLoaded(providers));
    } catch (e) {
      emit(ProviderError(e.toString()));
    }
  }

  // جلب مهندس بمعرف
  Future<void> fetchProviderById(int id) async {
    emit(ProviderLoading());
    try {
      final provider = await _providerRepo.getProviderById(id);
      if (provider != null) {
        emit(ProviderSingleLoaded(provider));
      } else {
        emit(ProviderError('Provider not found'));
      }
    } catch (e) {
      emit(ProviderError(e.toString()));
    }
  }

  // جلب مهندس ببريد (للمستخدم الحالي)
  Future<void> fetchProviderByEmail(String email) async {
    emit(ProviderLoading());
    try {
      final provider = await _providerRepo.getProviderByEmail(email);
      if (provider != null) {
        emit(ProviderSingleLoaded(provider));
      } else {
        emit(ProviderError('Provider not found'));
      }
    } catch (e) {
      emit(ProviderError(e.toString()));
    }
  }

  // إضافة مهندس جديد
  Future<void> addProvider(ProviderEntity provider) async {
    emit(ProviderLoading());
    try {
      await _providerRepo.addProvider(provider);
      emit(const ProviderSuccess('Provider added successfully!'));
      fetchAllProviders(); // تحديث القائمة تلقائيًا
    } catch (e) {
      emit(ProviderError(e.toString()));
    }
  }

  // تعديل مهندس
  Future<void> updateProvider(ProviderEntity provider) async {
    emit(ProviderLoading());
    try {
      await _providerRepo.updateProvider(provider);
      emit(const ProviderSuccess('Provider updated successfully!'));
      fetchAllProviders(); // تحديث القائمة تلقائيًا
    } catch (e) {
      emit(ProviderError(e.toString()));
    }
  }

  // تعديل مهندس ببريد
  Future<void> updateProviderByEmail(ProviderEntity provider, String email) async {
    emit(ProviderLoading());
    try {
      await _providerRepo.updateProviderByEmail(provider, email);
      emit(const ProviderSuccess('Profile updated successfully!'));
      // جلب البيانات المحدثة
      final updatedProvider = await _providerRepo.getProviderByEmail(email);
      if (updatedProvider != null) {
        emit(ProviderSingleLoaded(updatedProvider));
      }
    } catch (e) {
      emit(ProviderError(e.toString()));
    }
  }

  // حذف مهندس
  Future<void> deleteProvider(int id) async {
    emit(ProviderLoading());
    try {
      await _providerRepo.deleteProvider(id);
      emit(const ProviderSuccess('Provider deleted successfully!'));
      fetchAllProviders(); // تحديث القائمة تلقائيًا
    } catch (e) {
      emit(ProviderError(e.toString()));
    }
  }
}
