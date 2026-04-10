import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/reports/data/repo/report_repo.dart';
import 'package:build_guard/feature/reports/presentation/cubit/report_library_cubit.dart';
import 'package:build_guard/feature/reports/presentation/widgets/empty_report_widget.dart';
import 'package:build_guard/feature/reports/presentation/widgets/filter_sort_bottom_sheet.dart';
import 'package:build_guard/feature/reports/presentation/widgets/report_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ReportLibraryScreen extends StatelessWidget {
  const ReportLibraryScreen({
    super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ReportLibraryCubit(ReportRepo())..loadReports(),
      child: const _ReportLibraryView(),
    );
  }
}

class _ReportLibraryView extends StatelessWidget {
  const _ReportLibraryView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ReportLibraryCubit>();

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: SvgPicture.asset(
            AppImages.backArrowLibrary,
            width: 12.w,
            fit: BoxFit.scaleDown,
          ),
        ),
        title: Text(
          'Reports Library',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          BlocBuilder<ReportLibraryCubit, ReportLibraryState>(
            buildWhen: (_, current) => current is ReportLibraryLoaded,
            builder: (context, state) {
              if (state is! ReportLibraryLoaded) return const SizedBox.shrink();
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: GestureDetector(
                  onTap: () => _openFilterSheet(context, cubit, state),
                  child: SvgPicture.asset(AppIcons.filterReport),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<ReportLibraryCubit, ReportLibraryState>(
        builder: (context, state) {
          return switch (state) {
            ReportLibraryLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            ReportLibraryEmpty() => EmptyReportWidget(),
            ReportLibraryLoaded(:final reports) => ReportListWidget(
              reports: reports,
              onRename: cubit.renameReport,
              onDelete: cubit.deleteReport,
            ),
            ReportsLibraryError(:final errorMessage) => Center(
              child: Text(errorMessage),
            ),
            _ => const SizedBox.shrink(),
          };
        },
      ),
    );
  }

  void _openFilterSheet(
    BuildContext context,
    ReportLibraryCubit cubit,
    ReportLibraryLoaded state,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => FilterSortBottomSheet(
        selectedFilter: state.activeFilter,
        selectedSort: state.activeSort,
        onApply: (filter, sort) {
          cubit.applyFilterAndSort(filter, sort);
          Navigator.pop(context);
        },
      ),
    );
  }
}
