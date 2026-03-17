import 'package:build_guard/feature/reports/domain/filter_sort_enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FilterSortBottomSheet extends StatefulWidget {
  final RiskFilter selectedFilter;
  final SortOrder selectedSort;
  final void Function(RiskFilter, SortOrder) onApply;

  const FilterSortBottomSheet({
    super.key,
    required this.selectedFilter,
    required this.selectedSort,
    required this.onApply,
  });

  @override
  State<FilterSortBottomSheet> createState() => _FilterSortBottomSheetState();
}

class _FilterSortBottomSheetState extends State<FilterSortBottomSheet> {
  late RiskFilter _filter;
  late SortOrder _sort;

  @override
  void initState() {
    super.initState();
    _filter = widget.selectedFilter;
    _sort = widget.selectedSort;
  }

  void _reset() {
    setState(() {
      _filter = RiskFilter.all;
      _sort = SortOrder.newest;
    });
    widget.onApply(RiskFilter.all, SortOrder.newest);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 36.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag Handle
          Center(
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          SizedBox(height: 18.h),

          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filter & Sort',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff013958),
                ),
              ),
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 10.w),
                child: GestureDetector(
                  onTap: _reset,
                  child: Text(
                    'Reset',
                    style: TextStyle(
                      fontSize: 18.sp,
                      color: const Color(0xFF797979),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          // By Risk Level
          Text(
            'By Risk Level',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF797979),
            ),
          ),
          SizedBox(height: 10.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              _RiskChip(
                label: 'All',
                isSelected: _filter == RiskFilter.all,
                activeColor: const Color(0xFF013958),
                onTap: () => setState(() => _filter = RiskFilter.all),
              ),
              _RiskChip(
                label: 'Critical',
                isSelected: _filter == RiskFilter.critical,
                activeColor: const Color(0xFFE90303),
                onTap: () => setState(() => _filter = RiskFilter.critical),
              ),
              _RiskChip(
                label: 'Warning',
                isSelected: _filter == RiskFilter.warning,
                activeColor: const Color(0xFFFFB703),
                onTap: () => setState(() => _filter = RiskFilter.warning),
              ),
              _RiskChip(
                label: 'Safe',
                isSelected: _filter == RiskFilter.safe,
                activeColor: const Color(0xFF22D073),
                onTap: () => setState(() => _filter = RiskFilter.safe),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          // Sort By
          Text(
            'Sort By',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF797979),
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Expanded(
                child: _SortChip(
                  label: 'Newest First',
                  isSelected: _sort == SortOrder.newest,
                  onTap: () => setState(() => _sort = SortOrder.newest),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: _SortChip(
                  label: 'Oldest First',
                  isSelected: _sort == SortOrder.oldest,
                  onTap: () => setState(() => _sort = SortOrder.oldest),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          // Apply Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => widget.onApply(_filter, _sort),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF013958),
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
              child: Text(
                'Apply',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Risk Chip ─────────────────────────────────────────────────────────────────

class _RiskChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color activeColor;
  final VoidCallback onTap;

  const _RiskChip({
    required this.label,
    required this.isSelected,
    required this.activeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: EdgeInsets.symmetric(horizontal: 18.5.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: isSelected ? activeColor : Colors.transparent,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: activeColor, width: 2),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : activeColor,
          ),
        ),
      ),
    );
  }
}

// ── Sort Chip ─────────────────────────────────────────────────────────────────

class _SortChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SortChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: EdgeInsets.symmetric(vertical: 6.h),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF013958) : Colors.transparent,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected ? const Color(0xFF013958) : const Color(0xFF013958),
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : const Color(0xFF013958),
            ),
          ),
        ),
      ),
    );
  }
}