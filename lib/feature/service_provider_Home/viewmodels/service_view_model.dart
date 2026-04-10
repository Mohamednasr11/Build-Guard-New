import 'package:build_guard/feature/service_provider_Home/models/service.dart';
import 'package:flutter/material.dart';

class ProviderViewModel {
  final Provider _provider;

  ProviderViewModel(this._provider);
  Provider get provider => _provider;

  // Basic Info
  String get displayName => _provider.name;
  String get displayProfession => _provider.profession;
  String get displayImage => _provider.imageUrl;

  bool get isVerified => _provider.isVerified;

  // Status
  String get displayStatus => _provider.status.textStatus;
  Color get displayStatusColor => _provider.statusColor;
  Color get displayStatusTextColor=>_provider.statusTextColor;


  // Location
  bool get hasLocation => _provider.location != null;
  String? get displayLocation => _provider.location;

  // Rating
  bool get hasRating => _provider.rating != null;
  String? get displayRating => _provider.rating?.toStringAsFixed(1);

  // Review Count
  bool get hasReviewCount => _provider.reviewCount != null;
  String? get displayReviewCount =>
      _provider.reviewCount != null
          ? '(${_provider.reviewCount} Review${_provider.reviewCount! > 1 ? 's' : ''})'
          : null;
}