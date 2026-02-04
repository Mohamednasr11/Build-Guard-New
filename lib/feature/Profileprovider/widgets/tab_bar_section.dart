import 'package:flutter/material.dart';

class TabBarSection extends StatelessWidget {
  final TabController tabController;

  const TabBarSection({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
      padding: const EdgeInsets.only(left: 10, right: 10, top: 8, bottom: 8),
      decoration: BoxDecoration(
        color:  Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: TabBar(
        controller: tabController,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        splashBorderRadius: BorderRadius.circular(32),

        indicator: BoxDecoration(
          color: const Color(0xFF013958),
          borderRadius: BorderRadius.circular(24),
        ),

        labelColor: Colors.white,
        unselectedLabelColor: const Color(0xff797979),

        labelStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),

        tabs: const [
          Tab(child: _TabText('About'),),
          Tab(child: _TabText('Previous Work'),),
          Tab(child: _TabText('Reviews'),),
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
      ),
    );
  }
}
