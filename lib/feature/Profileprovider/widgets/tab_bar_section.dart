import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TabBarSection extends StatelessWidget {
  final TabController tabController;

  const TabBarSection({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 24.h),
      padding: EdgeInsets.only(left: 10.w, right: 10.w, top: 8.h, bottom: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: TabBar(
        controller: tabController,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        splashBorderRadius: BorderRadius.circular(32.r),
        indicator: BoxDecoration(
          color: const Color(0xFF013958),
          borderRadius: BorderRadius.circular(24.r),
        ),
        labelColor: Colors.white,
        unselectedLabelColor: const Color(0xff797979),
        labelStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 15.sp,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
        tabs: [
          Tab(child: _TabText('About')),
          Tab(child: _TabText('Previous Work')),
          Tab(child: _TabText('Reviews')),
        ],
      ),
    );
  }
}

class _TabText extends StatelessWidget {
  final String text;
  const _TabText(this.text);

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        text,
        maxLines: 1,
        style: TextStyle(fontSize: 14.sp),
      ),
    );
  }
}