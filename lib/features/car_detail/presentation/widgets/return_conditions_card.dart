import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_checkbox.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../home/domain/entities/car_ad.dart';

class ReturnConditionsCard extends StatelessWidget {
  const ReturnConditionsCard({
    Key? key,
    required this.carAd,
  }) : super(key: key);

  final CarAd? carAd;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
      child: CustomCard(
        topMargin: 0,
        bottomMargin: StyleConsts.margin,
        bottomPadding: StyleConsts.mediumMargin,
        decoration: StyleConsts.universalDecoration,
        width: double.infinity,
        children: [
          Row(
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Text(
                locale.onReturn,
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              if (carAd!.carWashed!)
                Row(
                  children: <Widget>[
                    const SizedBox(width: StyleConsts.mediumMargin),
                    CustomCheckBox(
                      squared: true,
                      isChecked: carAd!.carWashed ?? false,
                      margin: const EdgeInsetsDirectional.only(
                        end: StyleConsts.padding,
                      ),
                      onTap: () {},
                      size: 20.0,
                    ),
                    Text(
                      locale.carWashed,
                      style: TextStyles.textSmall,
                    ),
                  ],
                ),
              if (carAd!.fillThank!)
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    end: StyleConsts.padding,
                  ),
                  child: Row(
                    children: <Widget>[
                      if (!carAd!.carWashed!)
                        const SizedBox(
                          width: StyleConsts.mediumMargin,
                        ),
                      CustomCheckBox(
                        squared: true,
                        isChecked: carAd!.fillThank ?? false,
                        margin: const EdgeInsetsDirectional.only(
                          end: StyleConsts.padding,
                        ),
                        onTap: () {},
                        size: 20.0,
                      ),
                      Text(
                        locale.fillTheTank,
                        style: TextStyles.textSmall,
                      ),
                      const SizedBox(width: StyleConsts.mediumMargin),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
