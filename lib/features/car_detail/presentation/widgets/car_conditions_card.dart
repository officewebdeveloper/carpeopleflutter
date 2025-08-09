import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../pages/car_condition_page.dart';

class CarConditionsCard extends StatelessWidget {
  const CarConditionsCard({
    Key? key,
    required this.carAd,
    required this.controller,
  }) : super(key: key);

  final CarAd? carAd;
  final GetStorageController? controller;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        Navigator.of(context).pushNamed(
          CarConditionPage.routeName,
          arguments: carAd,
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
        child: CustomCard(
          topMargin: 0,
          bottomMargin: StyleConsts.margin,
          decoration: StyleConsts.universalDecoration,
          width: double.infinity,
          children: [
            Row(
              children: <Widget>[
                const SizedBox(width: StyleConsts.mediumMargin),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        controller!.getUserId == carAd!.user!.id
                            ? locale!.conditionOfMyCar
                            : locale!.hostCarCondition,
                        style: TextStyles.textMediumBold,
                      ),
                      const CustomIcon(
                        icon: AppIcons.arrowRight,
                        size: StyleConsts.smallIconSize,
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  width: StyleConsts.mediumMargin,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
