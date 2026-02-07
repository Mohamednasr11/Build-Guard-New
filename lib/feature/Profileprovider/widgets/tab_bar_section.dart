import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TabBarSection extends StatelessWidget {
  final TabController tabController;

  const TabBarSection({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.shortestSide >= 600;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: isTablet ? 24.w : 12.w,
        vertical: isTablet ? 32.h : 24.h,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 8.h,
      ),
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
          fontSize: isTablet ? 16.sp : 15.sp,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: isTablet ? 15.sp : 14.sp,
          fontWeight: FontWeight.w500,
        ),
        tabs: const [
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
      child: Text(text, maxLines: 1),
    );
  }
}
