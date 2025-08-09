import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../home/domain/entities/car_ad.dart';

class AvailableDatesCard extends StatelessWidget {
  const AvailableDatesCard({
    Key? key,
    required this.carAd,
  }) : super(key: key);

  final CarAd? carAd;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final newDates = carAd!.fromToDates!
        .where(
          (fromToDate) => fromToDate.to!.isAfter(
            DateTime.now().add(
              const Duration(days: 1),
            ),
          ),
        )
        .toList();
    return newDates.isNotEmpty
        ? Container(
            margin: const EdgeInsets.symmetric(
              horizontal: StyleConsts.margin,
            ),
            child: CustomCard(
              topMargin: 0,
              width: double.infinity,
              bottomPadding: StyleConsts.mediumMargin,
              bottomMargin: StyleConsts.margin,
              topPadding: StyleConsts.mediumMargin,
              decoration: StyleConsts.universalDecoration,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: StyleConsts.mediumMargin,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        locale.swapAvailabilityDates,
                        textAlign: TextAlign.justify,
                        style: TextStyles.textMediumBold,
                      ),
                      if (carAd!.flexibleDate ?? false)
                        Container(
                          margin: const EdgeInsetsDirectional.only(
                            top: StyleConsts.textMargin,
                          ),
                          child: Text(
                            locale.datesAreFlexibleDetail,
                            style: TextStyles.textSmall.copyWith(
                              color: AppColors.textSubtitleColor,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const CustomDivider(
                  verticalMargin:
                      VerticalMargin.symmetric(margin: StyleConsts.padding),
                ),
                Align(
                  alignment: Alignment.center,
                  child: SizedBox(
                    height: 50 * newDates.length.toDouble(),
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: newDates.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          decoration: index % 2 == 0
                              ? null
                              : StyleConsts.boxBorder.copyWith(
                                  color: AppColors.greyItemBackground),
                          height: 42,
                          margin: const EdgeInsetsDirectional.only(
                            top: 6,
                            start: StyleConsts.mediumMargin,
                            end: StyleConsts.mediumMargin,
                          ),
                          padding: const EdgeInsetsDirectional.only(
                            start: StyleConsts.mediumMargin,
                          ),
                          child: _AvailableDateItem(
                            from: newDates[index].from,
                            to: newDates[index].to,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          )
        : const Offstage();
  }
}

class _AvailableDateItem extends StatelessWidget {
  const _AvailableDateItem({
    Key? key,
    required this.from,
    required this.to,
  }) : super(key: key);

  final DateTime? from;
  final DateTime? to;

  @override
  Widget build(BuildContext context) {
    if (from!.month == to!.month) {
      return Row(
        children: <Widget>[
          Text(
            '${from!.day}',
            style: TextStyles.textSmallBold,
          ),
          Text(
            ' ${AppLocalizations.of(context)!.to} ',
            style: TextStyles.textSmall,
          ),
          Text(
            '${to!.day} ${TimeUtil.getMonthName(AppLocalizations.of(context)!, to!.month)}',
            style: TextStyles.textSmallBold,
          ),
        ],
      );
    } else {
      return Row(children: <Widget>[
        Text(
          '${from!.day} ${TimeUtil.getMonthName(AppLocalizations.of(context)!, from!.month)}',
          style: TextStyles.textSmallBold,
        ),
        Text(
          ' ${AppLocalizations.of(context)!.to} ',
          style: TextStyles.textSmall,
        ),
        Text(
          '${to!.day} ${TimeUtil.getMonthName(AppLocalizations.of(context)!, to!.month)}',
          style: TextStyles.textSmallBold,
        )
      ]);
    }
  }
}
