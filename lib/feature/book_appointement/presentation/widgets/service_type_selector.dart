import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/book_appointement/domain/entities/service_type.dart';
import 'package:flutter/material.dart';


class ServiceTypeSelector extends StatelessWidget {
  final ServiceType selected;
  final ValueChanged<ServiceType> onSelected;

  const ServiceTypeSelector({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: ServiceType.values.map((type) {
        final isSelected = type == selected;
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: GestureDetector(
            onTap: () => onSelected(type),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primaryColor : Colors.white,
                borderRadius: BorderRadius.circular(90
                ),
                border: Border.all(
                  color: isSelected ? AppColors.primaryColor : AppColors.border,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    type.label,
                    style: TextStyle(
                      color: isSelected ? Colors.white :
                      Color(0xff013958),
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                  if (type.extraFee > 0) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8,
                          vertical: 2),
                      decoration: BoxDecoration(
                        color: Color(0xffFB8500),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '+${type.extraFee} EGP',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

