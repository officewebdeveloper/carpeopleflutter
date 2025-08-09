import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../app_constants/app_consts.dart';
import '../colors/app_colors.dart';

class AdaptiveScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final ObstructingPreferredSizeWidget? cupertinoNavBar;
  final Widget body;
  final Widget? floatingActionButton;
  final Color? backgroundColor;

  const AdaptiveScaffold({
    Key? key,
    required this.appBar,
    required this.cupertinoNavBar,
    required this.body,
    this.floatingActionButton,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return kIsIOS
        ? CupertinoPageScaffold(
            navigationBar: cupertinoNavBar,
            backgroundColor: backgroundColor,
            child: body,
          )
        : Scaffold(
            appBar: AppBar(
              toolbarHeight: 0,
              backgroundColor: AppColors.primaryColorDark,
              elevation: 0,
            ),
            body: Column(
              children: [
                appBar ?? const Offstage(),
                Expanded(child: body),
              ],
            ),
            backgroundColor: backgroundColor ?? AppColors.primaryBackground,
            floatingActionButton: floatingActionButton,
          );
  }
}
