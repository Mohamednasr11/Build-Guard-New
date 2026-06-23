import 'dart:io';

import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/reports/data/repo/report_repo.dart';
import 'package:build_guard/feature/reports/presentation/cubit/download_report_cubit.dart';
import 'package:build_guard/feature/reports/presentation/cubit/report_library_cubit.dart';
import 'package:build_guard/feature/reports/presentation/widgets/empty_report_widget.dart';
import 'package:build_guard/feature/reports/presentation/widgets/filter_sort_bottom_sheet.dart';
import 'package:build_guard/feature/reports/presentation/widgets/report_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:open_filex/open_filex.dart';

import '../../../../core/utils/extensions.dart';
import '../cubit/download_report_state.dart';
import '../widgets/pdf_generator_service.dart';

enum ReportLibraryMode { view, selection }

class ReportLibraryScreen extends StatelessWidget {
  final ReportLibraryMode mode;

  const ReportLibraryScreen({super.key, this.mode = ReportLibraryMode.view});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ReportLibraryCubit(ReportRepo())..loadReports(),
        ),
        BlocProvider(
          create: (_) => DownloadReportCubit(PdfGeneratorService()),
        ),
      ],
      child: _ReportLibraryView(mode: mode),
    );
  }
}

class _ReportLibraryView extends StatelessWidget {
  final ReportLibraryMode mode;

  const _ReportLibraryView({required this.mode});

  @override
  Widget build(BuildContext context) {
    final isSelection = mode == ReportLibraryMode.selection;

    return BlocListener<DownloadReportCubit, DownloadReportState>(
      listener: (context, state) {
        if (state is DownloadReportLoading) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('⏳ Generating PDF...'),
              duration: Duration(seconds: 1),
            ),
          );
        } else if (state is DownloadReportSuccess) {

          ShowToast.showToastSuccessTop(
            context: context,
            message: 'PDF downloaded successfully',
          );
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('✅ Report saved to Downloads'),
              action: SnackBarAction(
                label: 'Open',
                onPressed: () => OpenFilex.open(state.filePath),
              ),
            ),
          );
        } else if (state is DownloadReportFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('❌ ${state.message}')),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          toolbarHeight: 80.h,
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
              builder: (context, state) {
                if (state is! ReportLibraryLoaded) return const SizedBox.shrink();
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: GestureDetector(
                    onTap: () => _openFilterSheet(
                      context,
                      context.read<ReportLibraryCubit>(),
                      state,
                    ),
                    child: SvgPicture.asset(AppIcons.filterReport),
                  ),
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<ReportLibraryCubit, ReportLibraryState>(
          builder: (context, state) {
            final libCubit = context.read<ReportLibraryCubit>();
            final downloadCubit = context.read<DownloadReportCubit>();

            if (state is ReportLibraryLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ReportLibraryEmpty) {
              return EmptyReportWidget();
            }

            if (state is ReportLibraryLoaded) {
              return Column(
                children: [
                  Expanded(
                    child: ReportListWidget(
                      reports: state.reports,
                      isSelectionEnabled: isSelection,
                      selectedReportId: state.selectedReportId,
                      onRename: libCubit.renameReport,
                      onDelete: libCubit.deleteReport,
                      onDownload: (id) {
                        final report = libCubit.getReportById(id);
                        if (report != null) {
                          downloadCubit.downloadReport(report);
                        }
                      },
                      onReportSelected: (report) {
                        if (isSelection) libCubit.toggleSelection(report);
                      },
                    ),
                  ),

                  if (isSelection && state.selectedReportId != null)
                    Padding(
                      padding: EdgeInsets.all(16.w),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xffFB8500),
                          minimumSize: Size(double.infinity, 54.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        onPressed: () async {
                          String formatSize(int bytes) {
                            if (bytes < 1024) return '$bytes B';
                            if (bytes < 1024 * 1024) {
                              return '${(bytes / 1024).toStringAsFixed(1)} KB';
                            }
                            return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
                          }

                          final report = libCubit.selectedReport!;
                          String? fileSize;

                          if (report.imagePath != null) {
                            final file = File(report.imagePath!);
                            if (await file.exists()) {
                              final bytes = await file.length();
                              fileSize = formatSize(bytes);
                            }
                          }

                          if(!context.mounted)return;
                          Navigator.pop(context, {
                            'path': report.imagePath ?? '',
                            'name': report.name ?? 'AI Analysis',
                            'size': fileSize,
                          });
                        },
                        child: Text(
                          "Attach Selected Report (1)",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            }

            if (state is ReportsLibraryError) {
              return Center(child: Text(state.errorMessage));
            }

            return const SizedBox.shrink();
          },
        ),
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