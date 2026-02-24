import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/constant/images_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppointmentCalendar extends StatelessWidget {
  final DateTime focusedMonth;
  final DateTime? selectedDate;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;
  final ValueChanged<DateTime> onDateSelected;

  const AppointmentCalendar({
    super.key,
    required this.focusedMonth,
    required this.selectedDate,
    required this.onPreviousMonth,
    required this.onNextMonth,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          _buildHeader(),
          const SizedBox(height: 12),
          _buildWeekDayHeaders(),
          const SizedBox(height: 8),
          _buildCalendarGrid(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '${months[focusedMonth.month - 1]} ${focusedMonth.year}',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        Row(
          children: [
            GestureDetector(
              onTap: onPreviousMonth,
              child: SvgPicture.asset(AppIcons.left),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onNextMonth,
              child: SvgPicture.asset(AppIcons.right),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWeekDayHeaders() {
    const days = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: days
          .map(
            (d) => SizedBox(
              width: 36,
              child: Center(
                child: Text(
                  d,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildCalendarGrid() {
    final firstDayOfMonth = DateTime(focusedMonth.year, focusedMonth.month, 1);
    final lastDayOfMonth = DateTime(
      focusedMonth.year,
      focusedMonth.month + 1,
      0,
    );
    final startWeekday = firstDayOfMonth.weekday % 7;

    final List<Widget> rows = [];
    List<Widget> currentRow = [];

    final prevMonth = DateTime(focusedMonth.year, focusedMonth.month, 0);
    for (int i = startWeekday - 1; i >= 0; i--) {
      final day = prevMonth.day - i;
      final date = DateTime(prevMonth.year, prevMonth.month, day);
      currentRow.add(_buildDayCell(date, isCurrentMonth: false));
    }

    for (int day = 1; day <= lastDayOfMonth.day; day++) {
      final date = DateTime(focusedMonth.year, focusedMonth.month, day);
      currentRow.add(_buildDayCell(date, isCurrentMonth: true));

      if (currentRow.length == 7) {
        rows.add(
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: currentRow,
          ),
        );
        currentRow = [];
      }
    }

    if (currentRow.isNotEmpty) {
      int nextDay = 1;
      while (currentRow.length < 7) {
        final date = DateTime(
          focusedMonth.year,
          focusedMonth.month + 1,
          nextDay++,
        );
        currentRow.add(_buildDayCell(date, isCurrentMonth: false));
      }
      rows.add(
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: currentRow,
        ),
      );
    }

    return Column(
      children: rows
          .map(
            (row) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: row,
            ),
          )
          .toList(),
    );
  }

  Widget _buildDayCell(DateTime date, {required bool isCurrentMonth}) {
    final isSelected =
        selectedDate != null &&
        date.year == selectedDate!.year &&
        date.month == selectedDate!.month &&
        date.day == selectedDate!.day;

    return GestureDetector(
      onTap: isCurrentMonth ? () => onDateSelected(date) : null,
      child: SizedBox(
        width: 36,
        height: 36,
        child: Center(
          child: SizedBox(
            width: 32,
            height: 32,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (isSelected)
                  SvgPicture.asset(
                    AppIcons.indicator,
                    width: 32,
                    height: 32,
                  ),

                Text(
                  '${date.day}',
                  style: TextStyle(
                    fontSize: 14,
                    color: isSelected
                        ? Colors.white
                        : isCurrentMonth
                        ? AppColors.textPrimary
                        : AppColors.textSecondary.withValues(alpha: .5),
                    fontWeight:
                    isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
