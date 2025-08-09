import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../features/home/domain/entities/car_ad.dart';
import '../colors/app_colors.dart';
import '../styles/text_styles.dart';
import '../util/time_util.dart';

class FromToDateWidget extends StatelessWidget {
  final List<FromTo>? fromToDates;
  const FromToDateWidget({
    Key? key,
    required this.fromToDates,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    var firstFT = fromToDates![0];
    var lastFT = fromToDates![fromToDates!.length - 1];
    return firstFT.from!.month == lastFT.to!.month
        ? Row(
            children: <Widget>[
              Text(
                '${firstFT.from!.day}',
                style: TextStyles.textSmallBold,
              ),
              Text(
                ' ${locale!.to} ',
                style: TextStyles.textSmall
                    .copyWith(color: AppColors.textSubtitleColor),
              ),
              Text(
                '${lastFT.to!.day} ${TimeUtil.getMonthName(locale, lastFT.to!.month)}',
                style: TextStyles.textSmallBold,
              ),
            ],
          )
        : Row(
            children: <Widget>[
              Text(
                '${firstFT.from!.day} ${TimeUtil.getMonthName(locale!, firstFT.from!.month)}',
                style: TextStyles.textSmallBold,
              ),
              Text(
                ' ${locale.to} ',
                style: TextStyles.textSmall
                    .copyWith(color: AppColors.textSubtitleColor),
              ),
              Text(
                '${lastFT.to!.day} ${TimeUtil.getMonthName(locale, lastFT.to!.month)}',
                style: TextStyles.textSmallBold,
              ),
            ],
          );
  }
}
