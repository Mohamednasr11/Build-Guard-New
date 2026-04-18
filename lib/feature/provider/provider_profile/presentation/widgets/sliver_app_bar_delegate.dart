import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget tabBar;

  const SliverAppBarDelegate({required this.tabBar});

  @override
  double get minExtent => 100.0;
  @override
  double get maxExtent => 100.0;

  @override
  Widget build(
      BuildContext context,
      double shrinkOffset,
      bool overlapsContent,
      ) {
    return Material(
      type: MaterialType.transparency,
      child: Container(
        color: Colors.transparent,
        child: tabBar,
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return oldDelegate is SliverAppBarDelegate &&
        oldDelegate.tabBar != tabBar;
  }

  @override
  FloatingHeaderSnapConfiguration? get snapConfiguration => null;
}

