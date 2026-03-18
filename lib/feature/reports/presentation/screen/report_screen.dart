import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';
import 'package:build_guard/feature/reports/data/repo/report_repo.dart';
import 'package:build_guard/feature/reports/presentation/cubit/report_library_cubit.dart';
import 'package:build_guard/feature/reports/presentation/widgets/filter_sort_bottom_sheet.dart';
import 'package:build_guard/feature/reports/presentation/widgets/report_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ReportLibraryScreen extends StatelessWidget {
  const ReportLibraryScreen({super.key});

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
                  child: SvgPicture.asset(
                    AppIcons.filterReport,
                  ),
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
            ReportLibraryEmpty() => _EmptyState(),
            ReportLibraryLoaded(:final reports) => _ReportList(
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

// ── Empty State ───────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(AppImages.noReports),
          SizedBox(height: 24.h),
          Text(
            'No Scans Yet',
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Your inspection reports will\nappear here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16.sp,
              color: const Color(0xff797979),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Report List ───────────────────────────────────────────────────────────────

class _ReportList extends StatelessWidget {
  final List<AnalysisResultModel> reports;
  final void Function(String id, String newName) onRename;
  final void Function(String id) onDelete;

  const _ReportList({
    super.key,
    required this.reports,
    required this.onRename,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      itemCount: reports.length,
      itemBuilder: (_, index) {
        final report = reports[index];
        return ReportCard(
          report: report,
          onDelete: () => onDelete(report.id),
          onRename: (newName) => onRename(report.id, newName),
        );
      },
    );
  }
}
