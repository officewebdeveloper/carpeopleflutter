import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../app_constants/app_consts.dart';

class CustomRefreshableList extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final List<Widget> children;
  final EdgeInsetsGeometry padding;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  const CustomRefreshableList({
    Key? key,
    required this.onRefresh,
    required this.children,
    this.shrinkWrap = false,
    this.padding = EdgeInsets.zero,
    this.physics = const AlwaysScrollableScrollPhysics(),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return kIsIOS
        ? CustomScrollView(
            shrinkWrap: shrinkWrap,
            physics: physics,
            slivers: [
              CupertinoSliverRefreshControl(
                onRefresh: onRefresh,
              ),
              SliverPadding(
                padding: padding,
                sliver: SliverList(
                  delegate: SliverChildListDelegate(children),
                ),
              )
            ],
          )
        : RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView(
              physics: physics,
              shrinkWrap: shrinkWrap,
              padding: padding,
              children: children,
            ),
          );
  }
}
