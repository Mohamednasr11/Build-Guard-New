import 'dart:convert';
import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/provider/provider_profile/data/model/provider_entity.dart';
import 'package:build_guard/feature/provider/provider_profile/data/repo/provider_repo.dart';
import 'package:build_guard/feature/provider/provider_profile/database/provider_database.dart';
import 'package:build_guard/feature/service_provider_Home/models/service.dart';
import 'package:build_guard/feature/service_provider_Home/models/service_status.dart';
import 'package:build_guard/feature/service_provider_Home/viewmodels/service_view_model.dart';

class ProvidersListViewModel {
  final List<Provider> _allProviders = [];
  List<Provider> _filteredProviders = [];
  final ProviderRepo _repo = ProviderRepo(DatabaseHelper.instance);

  String _searchQuery = '';
  bool _availableOnly = false;

  List<ProviderViewModel> get providers =>
      _filteredProviders.map((p) => ProviderViewModel(p)).toList();
  List<Provider>getAllProviders()=>_allProviders;


  // ===== Load =====
  Future<void> loadProviders() async {
    _allProviders.clear();
    
    // Load from database
    final dbProviders = await _repo.getAllProviders();
    
    // Convert from ProviderEntity to Provider model
    for (var entity in dbProviders) {
      _allProviders.add(
        Provider.fromProfileModel(
          id: entity.id.toString(),
          name: entity.name,
          profession: entity.profession ?? 'Engineer',
          rating: 4.5,
          location: 'Egypt',
          countReview: 20,
          imageUrl: entity.image ?? AppImages.providerImage,
          isAvailable: true,
          isVerified: true,
        ),
      );
    }
    
    // Add mock data if database is empty (for testing)
    if (_allProviders.isEmpty) {
      _allProviders.addAll(_mockData());
    }

    _applyFilters();
  }

  // ===== Search =====
  void search(String query) {
    _searchQuery = query.trim().toLowerCase();
    _applyFilters();
  }

  // ===== Availability filter =====
  void toggleAvailability(bool value) {
    _availableOnly = value;
    _applyFilters();
  }
// dispose
  void dispose(){
    _allProviders.clear();
    _filteredProviders.clear();
  }
  void clearFilters() {
    _searchQuery = '';
    _availableOnly = false;
    _applyFilters();
  }

  // ===== Filters logic =====
  void _applyFilters() {
    var result = _allProviders;

    if (_searchQuery.isNotEmpty) {
      result = result.where((p) {
        return p.name.toLowerCase().contains(_searchQuery) ||
            p.profession.toLowerCase().contains(_searchQuery);
      }).toList();
    }

    if (_availableOnly) {
      result =
          result.where((p) => p.status is AvailableStatus).toList();
    }

    _filteredProviders = result;
  }

  // ===== Mock Data =====
  List<Provider> _mockData() {
    return [
      Provider(
        id: '1',
        name: 'Helal Ghanem',
        profession: 'Structural Integrity',
        status: ProviderStatus.available(),
        statusColor: AppColors.statusAvailableColor,
        imageUrl: AppImages.providerImage,
        statusTextColor:AppColors.statusTextAvailableColor,
        location: 'Giza',
        rating: 4.5,
        reviewCount: 20,
        isVerified: true,
      ),
      Provider(
        id: '2',
        name: 'Ahmad Ali',
        profession: 'Civil Engineer',
        status: ProviderStatus.available(),
        statusColor: AppColors.statusAvailableColor,
        statusTextColor:AppColors.statusTextAvailableColor,
        imageUrl: AppImages.providerImage,
        location: 'Giza',
        rating: 4.5,
        reviewCount: 20,
          isVerified: false,
      ),
      Provider(
        id: '3',
        name: 'Ahmad Ali',
        profession: 'Civil Engineer',
        status: ProviderStatus.unavailable(),
        statusColor: AppColors.statusUnavailableColor,
       statusTextColor:  AppColors.statusTextUnavailableColor,
        imageUrl: AppImages.providerImage,
        location: 'Giza',
        rating: 4.5,
        reviewCount: 20,
        isVerified: true,
      ),
      Provider(
        id: '5',
        name: 'Ahmad Ali',
        profession: 'Civil Engineer',
        status: ProviderStatus.available(),
        statusColor: AppColors.statusAvailableColor,
        statusTextColor:AppColors.statusTextAvailableColor,
        imageUrl: AppImages.providerImage,
        location: 'Giza',
        rating: 4.5,
        reviewCount: 20,
        isVerified: false,
      ),
      Provider(
        id: '6',
        name: 'Ahmad Ali',
        profession: 'Civil Engineer',
        status: ProviderStatus.unavailable(),
        statusColor: AppColors.statusUnavailableColor,
        statusTextColor:  AppColors.statusTextUnavailableColor,
        imageUrl: AppImages.providerImage,
        location: 'Giza',
        rating: 4.5,
        reviewCount: 20,
        isVerified: true,
      ),
      Provider(
        id: '7',
        name: 'Ahmad Ali',
        profession: 'Civil Engineer',
        status: ProviderStatus.available(),
        statusColor: AppColors.statusAvailableColor,
        statusTextColor:AppColors.statusTextAvailableColor,
        imageUrl: AppImages.providerImage,
        location: 'Giza',
        rating: 4.5,
        reviewCount: 20,
        isVerified: false,
      ),Provider(
        id: '8',
        name: 'Ahmad Ali',
        profession: 'Civil Engineer',
        status: ProviderStatus.available(),
        statusColor: AppColors.statusAvailableColor,
        statusTextColor:AppColors.statusTextAvailableColor,
        imageUrl: AppImages.providerImage,
        location: 'Giza',
        rating: 4.5,
        reviewCount: 20,
        isVerified: false,
      ),
    ];
  }
}
