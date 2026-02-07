import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TabBarSection extends StatelessWidget {
  final TabController tabController;

  const TabBarSection({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 0.h,
      ),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 17.5.h),
        padding: EdgeInsets.only(
          left: 4.w,
          right: 4.w,
          top: 10.h,
          bottom: 10.h,
        ),
        decoration: BoxDecoration(
          color:  Colors.white,
          borderRadius: BorderRadius.circular(32.r),
        ),
        child: TabBar(
          controller: tabController,
          indicatorSize: TabBarIndicatorSize.tab,
          automaticIndicatorColorAdjustment: true,
          indicatorAnimation: TabIndicatorAnimation.elastic,
          dividerColor: Colors.transparent,
          indicator: BoxDecoration(
            color: const Color(0xFF013958),
            borderRadius: BorderRadius.circular(24.r),
          ),
          indicatorPadding: EdgeInsets.zero,
          labelPadding: EdgeInsets.zero,
          labelColor: Colors.white,
          unselectedLabelColor: const Color(0xFF797979),
          labelStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
          tabs: [
            _buildTab('About'),
            _buildTab('Previous Work'),
            _buildTab('Reviews'),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String text) {
    return Container(
      alignment: Alignment.center,
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}