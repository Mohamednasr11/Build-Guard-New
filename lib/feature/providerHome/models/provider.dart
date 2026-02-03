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
}
