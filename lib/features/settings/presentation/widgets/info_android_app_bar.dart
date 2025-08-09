import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/custom_divider.dart';

class InfoAndroidAppBar extends StatelessWidget implements PreferredSizeWidget {
  const InfoAndroidAppBar({
    Key? key,
    required this.title,
    required this.leading,
  }) : super(key: key);

  final Widget title;
  final Widget leading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kToolbarHeight,
      child: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        elevation: StyleConsts.appBarElevation,
        toolbarHeight: 66,
        shadowColor: AppColors.shadowColor,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: CustomDivider(),
        ),
        leading: leading,
        title: title,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(66);
}
