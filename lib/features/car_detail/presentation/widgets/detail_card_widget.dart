import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/util/time_util.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/entities/ad_price.dart';

class DetailCardWidget extends StatelessWidget {
  const DetailCardWidget({
    Key? key,
    required this.controller,
    required this.carAd,
    required this.myCars,
    required this.onSwapTap,
  }) : super(key: key);

  final GetStorageController? controller;
  final CarAd? carAd;
  final List<AdPrice>? myCars;
  final VoidCallback? onSwapTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.mediumMargin,
      ),
      margin: EdgeInsetsDirectional.only(
        bottom: StyleConsts.margin,
        top: carAd!.adFiles!.isNotEmpty ? 0 : StyleConsts.margin,
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      decoration: StyleConsts.universalDecoration,
      child: Column(
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.mediumMargin,
              end: StyleConsts.mediumMargin,
              start: StyleConsts.mediumMargin,
            ),
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                if (carAd!.user!.id != controller!.getUserId)
                  _DetailTopRow(
                    controller: controller,
                    myCars: myCars,
                    onSwapTap: onSwapTap,
                  ),
                DetailBottomRow(carAd: carAd),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DetailBottomRow extends StatelessWidget {
  const DetailBottomRow({
    Key? key,
    required this.carAd,
  }) : super(key: key);

  final CarAd? carAd;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(
          '${carAd!.car!.brandName ?? 'N/A'} ${carAd!.car!.model ?? 'N/A'} ${carAd!.year ?? 'N/A'}',
          textAlign: TextAlign.justify,
          style: TextStyles.textSmallBold.copyWith(
            fontSize: 11,
          ),
        ),
        Text(
          carAd!.fromToDates!.isNotEmpty
              ? carAd!.fromToDates!.length == 1
                  ? TimeUtil.getFromToDateString(
                      locale!,
                      FromTo(
                        from: carAd!.fromToDates![0].from,
                        id: "",
                        to: carAd!.fromToDates![0].to,
                      ),
                    )
                  : locale!.selectedDates
              : carAd!.availabilityDate == 1
                  ? locale!.allDays
                  : locale!.availableWeekends,
          style: TextStyles.textSmallBold.copyWith(
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

class _DetailTopRow extends StatelessWidget {
  const _DetailTopRow({
    Key? key,
    required this.controller,
    required this.myCars,
    required this.onSwapTap,
  }) : super(key: key);

  final GetStorageController? controller;
  final List<AdPrice>? myCars;
  final VoidCallback? onSwapTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    AdPrice? defaultPrice = AppUtil.getDefaultCarPrice(controller, myCars);

    if (defaultPrice != null) {
      return Container(
        margin: const EdgeInsetsDirectional.only(
          bottom: StyleConsts.mediumMargin,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: onSwapTap,
              child: Text(
                defaultPrice.perDayIncome == 0
                    ? locale!.swapItForFree
                    : '${defaultPrice.perDayIncome! >= 0 ? locale!.earn : locale!.swappingFor} ${locale.currency} ${defaultPrice.perDayIncome!.abs()} / ${locale.eDay}',
                style: TextStyles.textMediumBold.copyWith(
                  color: AppColors.accentColor,
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return const Offstage();
    }
  }
}
