import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/widgets/custom_cupertino_nav.dart';

class InfoIOSNavigationBar extends StatelessWidget
    implements ObstructingPreferredSizeWidget {
  const InfoIOSNavigationBar({
    Key? key,
    required this.title,
    required this.leading,
  }) : super(key: key);

  final Widget title;
  final Widget leading;

  @override
  Widget build(BuildContext context) {
    return CustomCupertinoNavigationBar(
      navBarHeight: 66,
      backgroundColor: Colors.white,
      border: const Border(
        bottom: BorderSide(
          width: 1,
          color: AppColors.dividerColor,
        ),
      ),
      automaticallyImplyLeading: false,
      leading: leading,
      middle: title,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(66);

  @override
  bool shouldFullyObstruct(BuildContext context) {
    final Color backgroundColor =
        CupertinoDynamicColor.maybeResolve(Colors.white, context) ??
            CupertinoTheme.of(context).barBackgroundColor;
    return backgroundColor.alpha == 0xFF;
  }
}
