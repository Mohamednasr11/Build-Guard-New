import 'package:flutter/material.dart';

import '../../../core/constant/color_const.dart';

sealed class ProviderStatus {
  final String textStatus;
  final Color colorStatus;

  const ProviderStatus({required this.textStatus, required this.colorStatus});

  static ProviderStatus available(){
  return AvailableStatus._();

  }

  static ProviderStatus unavailable() {
    return UnavailableStatus._();
  }
}

class AvailableStatus extends ProviderStatus {
  AvailableStatus._()
      : super(
    textStatus: 'Available',
    colorStatus: AppColors.statusTextAvailableColor,
  );
}

class UnavailableStatus extends ProviderStatus {
  UnavailableStatus._()
      : super(
    textStatus: 'Unavailable',
    colorStatus: AppColors.statusTextUnavailableColor,
  );
}