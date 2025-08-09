import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_icon.dart';

class FaqItem extends StatelessWidget {
  const FaqItem({
    Key? key,
    required this.locale,
    required this.title,
    required this.detail,
    required this.isCollapsed,
    required this.index,
    required this.onFaqItemTap,
  }) : super(key: key);

  final AppLocalizations locale;
  final String? title;
  final String? detail;
  final bool isCollapsed;
  final int index;
  final VoidCallback onFaqItemTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      width: double.infinity,
      duration: const Duration(milliseconds: AppConsts.animationDefault),
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.margin,
        end: StyleConsts.margin,
        bottom: StyleConsts.margin,
      ),
      decoration: StyleConsts.universalDecoration,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onFaqItemTap,
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: StyleConsts.mediumMargin,
                  end: StyleConsts.mediumMargin,
                  top: StyleConsts.mediumMargin,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      title!,
                      style: TextStyles.textMediumBold,
                    ),
                    if (isCollapsed)
                      const CustomIcon(
                        icon: AppIcons.arrowUp,
                        color: AppColors.textSubtitleColor,
                        size: StyleConsts.smallIconSize,
                      )
                    else
                      const CustomIcon(
                        icon: AppIcons.arrowDown,
                        color: AppColors.textSubtitleColor,
                        size: StyleConsts.smallIconSize,
                      )
                  ],
                ),
              ),
              AnimatedContainer(
                duration:
                    const Duration(milliseconds: AppConsts.animationDefault),
                padding: const EdgeInsetsDirectional.only(
                  start: StyleConsts.mediumMargin,
                  end: StyleConsts.mediumMargin,
                ),
                margin: EdgeInsetsDirectional.only(
                  bottom: StyleConsts.mediumMargin,
                  top: isCollapsed ? 4 : 0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    if (isCollapsed)
                      Text(
                        detail!,
                        style: TextStyles.textMedium
                            .copyWith(color: const Color(0xff454D4F)),
                        textAlign: TextAlign.justify,
                      )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
