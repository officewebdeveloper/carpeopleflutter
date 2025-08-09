import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/enums/more_cars.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../pages/more_cars_page.dart';

class OtherOptionsCard extends StatelessWidget {
  const OtherOptionsCard({
    Key? key,
    required this.carAd,
  }) : super(key: key);

  final CarAd? carAd;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.padding,
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      child: CustomCard(
        bottomPadding: 0,
        topMargin: 0,
        decoration: StyleConsts.universalDecoration,
        topPadding: 0,
        width: double.infinity,
        children: [
          ListTile(
            contentPadding: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
              end: StyleConsts.mediumMargin,
            ),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(StyleConsts.borderRadius),
                topRight: Radius.circular(StyleConsts.borderRadius),
              ),
            ),
            onTap: () {
              const MoreCarType moreCarType = MoreCarType.lessExpensiveCars;
              Map<String, dynamic> data = {
                "adId": carAd!.id,
                "moreCarsType": moreCarType,
              };
              Navigator.of(context).pushNamed(
                MoreCarsPage.routeName,
                arguments: data,
              );
            },
            leading: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  locale.seeLessExpensiveCars,
                  style: TextStyles.textSmallBold,
                ),
              ],
            ),
            trailing: const CustomIcon(
              icon: AppIcons.arrowRight,
              size: StyleConsts.smallIconSize,
            ),
          ),
          const CustomDivider(),
          ListTile(
            contentPadding: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
              end: StyleConsts.mediumMargin,
            ),
            onTap: () {
              const MoreCarType moreCarType = MoreCarType.moreExpensiveCars;
              Map<String, dynamic> data = {
                "adId": carAd!.id,
                "moreCarsType": moreCarType,
              };
              Navigator.of(context).pushNamed(
                MoreCarsPage.routeName,
                arguments: data,
              );
            },
            leading: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  locale.seeMoreExpensiveCars,
                  style: TextStyles.textSmallBold,
                ),
              ],
            ),
            trailing: const CustomIcon(
              icon: AppIcons.arrowRight,
              size: StyleConsts.smallIconSize,
            ),
          ),
          const CustomDivider(),
          ListTile(
            contentPadding: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
              end: StyleConsts.mediumMargin,
            ),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(StyleConsts.borderRadius),
                bottomRight: Radius.circular(StyleConsts.borderRadius),
              ),
            ),
            onTap: () {
              const MoreCarType moreCarType = MoreCarType.samePriceCars;
              Map<String, dynamic> data = {
                "adId": carAd!.id,
                "moreCarsType": moreCarType,
              };
              Navigator.of(context).pushNamed(
                MoreCarsPage.routeName,
                arguments: data,
              );
            },
            leading: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  locale.seeSamePriceCars,
                  style: TextStyles.textSmallBold,
                ),
              ],
            ),
            trailing: const CustomIcon(
              icon: AppIcons.arrowRight,
              size: StyleConsts.smallIconSize,
            ),
          ),
        ],
      ),
    );
  }
}
