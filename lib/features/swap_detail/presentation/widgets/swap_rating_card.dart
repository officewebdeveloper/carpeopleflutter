import 'package:flutter/material.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_rating_bar.dart';
import '../../../../core/widgets/custom_row.dart';

class SwapRatingCard extends StatelessWidget {
  const SwapRatingCard({
    Key? key,
    required this.title,
    required this.rate,
  }) : super(key: key);

  final String title;
  final int rate;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
      child: CustomCard(
        topMargin: StyleConsts.margin,
        bottomPadding: StyleConsts.mediumMargin,
        topPadding: StyleConsts.mediumMargin,
        width: double.infinity,
        decoration: StyleConsts.universalDecoration,
        children: [
          CustomRow(
            horizontalMargin: const HorizontalMargin.symmetric(
              margin: StyleConsts.mediumMargin,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  title,
                  style: TextStyles.textTitleMediumBold,
                ),
                CustomRatingBar(
                  size: 18.5,
                  rating: rate,
                  hollowColor: AppColors.starDeactiveColor,
                  filledColor: AppColors.starColor,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
