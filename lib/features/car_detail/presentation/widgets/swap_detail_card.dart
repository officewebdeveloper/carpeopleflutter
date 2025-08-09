import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/car_detail_util.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/view_on_map.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../map/data/models/custom_lat_lng.dart';

class SwapDetailCard extends StatelessWidget {
  const SwapDetailCard({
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
        width: double.infinity,
        topMargin: 0,
        bottomMargin: StyleConsts.margin,
        decoration: StyleConsts.universalDecoration,
        children: [
          Row(
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Text(
                locale.swapDetail,
                style: TextStyles.textMediumBold,
              )
            ],
          ),
          const CustomDivider(
            verticalMargin:
                VerticalMargin.symmetric(margin: StyleConsts.padding),
          ),
          Row(
            children: [
              const SizedBox(width: StyleConsts.mediumMargin),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    locale.swapTime,
                    style: TextStyles.textMediumBold,
                  ),
                  Text(
                    CarDetailUtil.swapTimeString(locale, carAd!.fromToTime!),
                    style: TextStyles.textSmall.copyWith(
                      color: AppColors.textSubtitleColor,
                    ),
                  )
                ],
              ),
              const SizedBox(width: StyleConsts.mediumMargin),
            ],
          ),
          const CustomDivider(
            verticalMargin:
                VerticalMargin.symmetric(margin: StyleConsts.padding),
          ),
          Row(
            children: [
              const SizedBox(width: StyleConsts.mediumMargin),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    locale.area,
                    style: TextStyles.textMediumBold,
                  ),
                  Text(
                    carAd!.area != null ? carAd!.area!.content! : "N/A",
                    style: TextStyles.textSmall.copyWith(
                      color: AppColors.textSubtitleColor,
                    ),
                  )
                ],
              ),
              const SizedBox(width: StyleConsts.mediumMargin),
            ],
          ),
          const CustomDivider(
            verticalMargin:
                VerticalMargin.symmetric(margin: StyleConsts.padding),
          ),
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
              end: StyleConsts.mediumMargin,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      locale.pickupAndReturnLoc,
                      style: TextStyles.textMediumBold,
                    ),
                    ViewOnMap(
                      latLng: CustomLatLng(
                        carAd!.latitude as double? ?? 25.1008,
                        carAd!.longitude as double? ?? 55.2605,
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    top: StyleConsts.textMargin,
                  ),
                  child: Text(
                    carAd!.address ?? 'N/A',
                    style: TextStyles.textSmall.copyWith(
                      color: AppColors.textSubtitleColor,
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
