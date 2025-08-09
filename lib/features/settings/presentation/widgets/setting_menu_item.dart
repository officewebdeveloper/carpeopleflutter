import 'package:flutter/material.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_icon.dart';

class SettingMenuItem extends StatelessWidget {
  const SettingMenuItem({
    Key? key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.isFirstItem = false,
    this.isLastItem = false,
    this.singleItem = false,
    this.hasDivider,
    this.titleColor = AppColors.textTitleColor,
    this.iconColor = Colors.black,
    this.showArrow = true,
  }) : super(key: key);

  final String title;
  final String icon;
  final VoidCallback onTap;
  final bool isFirstItem;
  final bool isLastItem;
  final bool singleItem;
  final bool? hasDivider;
  final Color titleColor;
  final Color iconColor;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius(),
        child: Column(
          children: [
            SizedBox(
                height: isFirstItem || singleItem
                    ? StyleConsts.mediumMargin
                    : StyleConsts.padding),
            Container(
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: borderRadius(),
              ),
              child: Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: StyleConsts.mediumMargin,
                  end: StyleConsts.mediumMargin,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          CustomIcon(
                            icon: icon,
                            color: iconColor,
                          ),
                          const SizedBox(width: StyleConsts.mediumMargin),
                          Text(
                            title,
                            style: TextStyles.textMedium
                                .copyWith(color: titleColor),
                          ),
                        ],
                      ),
                    ),
                    if (showArrow)
                      const CustomIcon(
                        icon: AppIcons.arrowRight,
                        size: StyleConsts.smallIconSize,
                      )
                  ],
                ),
              ),
            ),
            if (isLastItem || singleItem)
              const SizedBox(height: StyleConsts.mediumMargin),
            if (hasDivider == null)
              const CustomDivider(
                verticalMargin: VerticalMargin(top: StyleConsts.padding),
              )
          ],
        ),
      ),
    );
  }

  BorderRadius? borderRadius() {
    return singleItem
        ? const BorderRadius.only(
            topLeft: Radius.circular(StyleConsts.borderRadius),
            topRight: Radius.circular(StyleConsts.borderRadius),
            bottomLeft: Radius.circular(StyleConsts.borderRadius),
            bottomRight: Radius.circular(StyleConsts.borderRadius),
          )
        : isFirstItem
            ? const BorderRadius.only(
                topLeft: Radius.circular(StyleConsts.borderRadius),
                topRight: Radius.circular(StyleConsts.borderRadius),
              )
            : isLastItem
                ? const BorderRadius.only(
                    bottomLeft: Radius.circular(StyleConsts.borderRadius),
                    bottomRight: Radius.circular(StyleConsts.borderRadius),
                  )
                : null;
  }
}
