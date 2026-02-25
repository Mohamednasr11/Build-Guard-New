import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/book_appointement/domain/entities/time_slot.dart';
import 'package:flutter/material.dart';


class TimeSlotSelector extends StatelessWidget {
  final List<TimeSlot> timeSlots;
  final String? selectedTimeSlot;
  final ValueChanged<String> onSelected;

  const TimeSlotSelector({
    required this.timeSlots,
    required this.selectedTimeSlot,
    required this.onSelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 2.6,
      ),
      itemCount: timeSlots.length,
      itemBuilder: (context, index) {
        final slot = timeSlots[index];
        final isSelected = slot.label == selectedTimeSlot;
        final isAvailable = slot.isAvailable;

        return GestureDetector(
          onTap: isAvailable ? () => onSelected(slot.label) : null,
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xff013958)
                  : isAvailable
                      ? Colors.white
                      : AppColors.textSecondary.withValues(alpha: .08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              slot.label,
              style: TextStyle(
                color: isSelected
                    ? Colors.white
                    : isAvailable
                        ? const Color(0xff013958)
                        : AppColors.textSecondary.withValues(alpha: .4),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        );
      },
    );
  }
}
