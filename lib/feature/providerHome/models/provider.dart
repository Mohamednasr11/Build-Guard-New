import 'package:flutter/material.dart';
import 'provider_status.dart';

class Provider {
  final String id;
  final String name;
  final String profession;
  final ProviderStatus status;
  final String? location;
  final Color statusColor;
  final Color statusTextColor;
  final double? rating;
  final int? reviewCount;
  final String imageUrl;
  final bool isVerified;

  Provider({
    required this.id,
    required this.name,
    required this.profession,
    required this.status,
    required this.statusColor,
    required this.imageUrl,
    this.location,
    this.rating,
    required this.statusTextColor,
    this.reviewCount,
    this.isVerified = false,
  });

  int get countReview => reviewCount ?? 0;
  bool get isAvailable => status is AvailableStatus;

  factory Provider.fromProfileModel({
    required String id,
    required String name,
    required String profession,
    required double rating,
    required String location,
    required int countReview,
    required String imageUrl,
    required bool isAvailable,
    required bool isVerified,
  }) {
    return Provider(
      id: id,
      name: name,
      profession: profession,
      status: isAvailable
          ? ProviderStatus.available()
          : ProviderStatus.unavailable(),
      statusColor: isAvailable
          ? ProviderStatus.available().colorStatus
          : ProviderStatus.unavailable().colorStatus,
      statusTextColor: isAvailable
          ? Colors.white
          : ProviderStatus.unavailable().colorStatus,
      imageUrl: imageUrl,
      location: location,
      rating: rating,
      reviewCount: countReview,
      isVerified: isVerified,
    );
  }

}