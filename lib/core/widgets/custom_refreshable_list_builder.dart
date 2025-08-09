import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../app_constants/app_consts.dart';

class CustomRefreshableListBuilder extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final Widget Function(BuildContext context, int index) builder;
  final int itemCount;
  final ScrollController? controller;
  final EdgeInsetsGeometry padding;
  final ScrollPhysics? physics;
  final bool shrinkWrap;
  const CustomRefreshableListBuilder({
    Key? key,
    required this.onRefresh,
    required this.builder,
    required this.itemCount,
    this.controller,
    this.shrinkWrap = false,
    this.physics = const AlwaysScrollableScrollPhysics(),
    this.padding = EdgeInsets.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return kIsIOS
        ? CustomScrollView(
            shrinkWrap: shrinkWrap,
            controller: controller,
            physics: physics,
            slivers: [
              CupertinoSliverRefreshControl(
                onRefresh: onRefresh,
              ),
              SliverPadding(
                padding: padding,
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    builder,
                    childCount: itemCount,
                  ),
                ),
              )
            ],
          )
        : RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView.builder(
              shrinkWrap: shrinkWrap,
              physics: physics,
              padding: padding,
              controller: controller,
              itemCount: itemCount,
              itemBuilder: builder,
            ),
          );
  }
}
