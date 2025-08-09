import 'package:flutter/material.dart';

import '../styles/text_styles.dart';
import 'custom_divider.dart';
import 'empty_icon.dart';

class AndroidAppBar extends StatelessWidget implements PreferredSizeWidget {
  AndroidAppBar({
    Key? key,
    required this.title,
    this.leading,
    this.actions,
    this.hasDivider = true,
  }) : super(key: key);

  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool hasDivider;

  final AppBar appBar = AppBar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kToolbarHeight,
      child: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: hasDivider
            ? const PreferredSize(
                preferredSize: Size.fromHeight(1),
                child: CustomDivider(),
              )
            : null,
        leading: leading,
        title: Center(
          child: SizedBox(
            width: double.infinity,
            child: Text(
              title,
              style: TextStyles.textExtraLargeBold.copyWith(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        actions: actions ??
            [
              const EmptyIcon(),
            ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
