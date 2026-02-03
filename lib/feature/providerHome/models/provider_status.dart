import 'package:flutter/material.dart';

import '../../../core/constant/color_const.dart';

sealed class ProviderStatus {
  final String textStatus;
  final Color colorStatus;

  const ProviderStatus({required this.textStatus, required this.colorStatus});

  // Factory constructors for each status
  factory ProviderStatus.available() = AvailableStatus;

  factory ProviderStatus.unavailable() = UnavailableStatus;
}

class AvailableStatus extends ProviderStatus {
  AvailableStatus()
      : super(
    textStatus: 'Available',
    colorStatus: AppColor.statusTextAvailableColor,
  );
}

class UnavailableStatus extends ProviderStatus {
  UnavailableStatus()
      : super(
    textStatus: 'Unavailable',
    colorStatus: AppColor.statusTextUnavailableColor,
  );
}