import 'package:flutter/material.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../my_ads/data/models/tag_model.dart';

class SystemMessageCard extends StatelessWidget {
  const SystemMessageCard({
    Key? key,
    required this.infoTag,
  }) : super(key: key);

  final TagModel? infoTag;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.margin,
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      child: CustomCard(
        topMargin: 0,
        width: double.infinity,
        bottomPadding: StyleConsts.mediumMargin,
        topPadding: 0,
        decoration: StyleConsts.universalDecoration,
        children: [
          Container(
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(StyleConsts.borderRadius),
                topRight: Radius.circular(StyleConsts.borderRadius),
              ),
              color: AppColors.systemMsgBackgroundColor,
            ),
            child: Text(
              infoTag!.infoTitle,
              style: TextStyles.textMediumBold.copyWith(
                color: AppColors.accentColor,
              ),
            ),
          ),
          Container(
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.margin,
              start: StyleConsts.mediumMargin,
              end: StyleConsts.mediumMargin,
            ),
            child: Text(
              infoTag!.infoDetail!,
              style: TextStyles.textSmall.copyWith(
                color: AppColors.textSubtitleColor,
              ),
            ),
          )
        ],
      ),
    );
  }
}
