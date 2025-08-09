import 'package:flutter/material.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_icon.dart';

class ProfileMenuItem extends StatelessWidget {
  const ProfileMenuItem({
    Key? key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.isFirstItem = false,
    this.isLastItem = false,
    this.hasDivider,
  }) : super(key: key);

  final String title;
  final String icon;
  final VoidCallback onTap;
  final bool isFirstItem;
  final bool isLastItem;
  final bool? hasDivider;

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
                height: isFirstItem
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
                            color: Colors.black,
                          ),
                          const SizedBox(width: StyleConsts.mediumMargin),
                          Text(
                            title,
                            style: TextStyles.textMedium,
                          ),
                        ],
                      ),
                    ),
                    const CustomIcon(
                      icon: AppIcons.arrowRight,
                      size: StyleConsts.smallIconSize,
                    )
                  ],
                ),
              ),
            ),
            if (isLastItem) const SizedBox(height: StyleConsts.mediumMargin),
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
    return isFirstItem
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
