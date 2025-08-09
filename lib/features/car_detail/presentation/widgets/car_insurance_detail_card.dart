import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_checkbox.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../home/domain/entities/car_ad.dart';

class CarInsuranceDetailCard extends StatelessWidget {
  const CarInsuranceDetailCard({
    Key? key,
    required this.carAd,
  }) : super(key: key);

  final CarAd? carAd;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.margin,
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: StyleConsts.mediumMargin),
      decoration: StyleConsts.universalDecoration,
      child: Column(
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.mediumMargin,
            ),
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: [
                    const SizedBox(width: StyleConsts.mediumMargin),
                    Text(
                      locale.insuranceDetail,
                      style: TextStyles.textMediumBold,
                    ),
                  ],
                ),
                const CustomDivider(
                  verticalMargin: VerticalMargin.symmetric(
                    margin: StyleConsts.padding,
                  ),
                ),
                Row(
                  children: <Widget>[
                    const SizedBox(width: StyleConsts.mediumMargin),
                    CustomCheckBox(
                      squared: true,
                      size: 20,
                      isChecked: carAd!.insurance ?? false,
                      margin: const EdgeInsetsDirectional.only(
                        end: StyleConsts.padding,
                        start: 4,
                      ),
                      onTap: null,
                    ),
                    Text(
                      locale.carIsFullyInsured,
                      style: TextStyles.textSmall.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                    ),
                    const SizedBox(
                      width: StyleConsts.mediumMargin,
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
