import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../colors/app_colors.dart';
import '../styles/text_styles.dart';
import 'empty_icon.dart';

class IOSNavigationBar extends StatelessWidget
    implements ObstructingPreferredSizeWidget {
  const IOSNavigationBar({
    Key? key,
    required this.title,
    this.leading,
    this.trailing,
    this.heroTag,
    this.hasDivider = true,
  }) : super(key: key);

  final String title;
  final Widget? leading;
  final Widget? trailing;
  final bool hasDivider;
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    if (heroTag != null) {
      return CupertinoNavigationBar(
        heroTag: heroTag!,
        automaticallyImplyLeading: false,
        automaticallyImplyMiddle: false,
        backgroundColor: Colors.white,
        transitionBetweenRoutes: false,
        border: Border(
          bottom: BorderSide(
            width: hasDivider ? 1 : 0,
            color: hasDivider ? AppColors.dividerColor : Colors.transparent,
          ),
        ),
        padding: EdgeInsetsDirectional.zero,
        leading: leading,
        middle: Text(
          title,
          style: TextStyles.textExtraLargeBold.copyWith(fontSize: 18),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: trailing ?? const EmptyIcon(),
      );
    } else {
      return CupertinoNavigationBar(
        automaticallyImplyLeading: false,
        automaticallyImplyMiddle: false,
        backgroundColor: Colors.white,
        border: Border(
          bottom: BorderSide(
            width: hasDivider ? 1 : 0,
            color: hasDivider ? AppColors.dividerColor : Colors.transparent,
          ),
        ),
        padding: EdgeInsetsDirectional.zero,
        leading: leading,
        middle: Text(
          title,
          style: TextStyles.textExtraLargeBold.copyWith(fontSize: 18),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: trailing ?? const EmptyIcon(),
      );
    }
  }

  @override
  Size get preferredSize =>
      const Size.fromHeight(kMinInteractiveDimensionCupertino);

  @override
  bool shouldFullyObstruct(BuildContext context) {
    final Color backgroundColor =
        CupertinoDynamicColor.maybeResolve(Colors.white, context) ??
            CupertinoTheme.of(context).barBackgroundColor;
    return backgroundColor.alpha == 0xFF;
  }
}
