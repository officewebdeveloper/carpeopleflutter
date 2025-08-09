import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/swap_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../../swap_detail/domain/util/swap_util.dart';

class TimeCalculatingWidget extends StatelessWidget {
  const TimeCalculatingWidget({
    Key? key,
    required this.swap,
  }) : super(key: key);

  final SwapRequest swap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    if (swap.swapStatus.index >= SwapStatus.swapping.index ||
        userStartedSwapping) {
      return Column(
        children: [
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
              end: StyleConsts.mediumMargin,
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        locale.timeSpent,
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: StyleConsts.textMargin),
                      Text(
                        SwapUtil.getTimeSpentSwap(locale, swap),
                        style: TextStyles.textSmall.copyWith(
                          color: AppColors.textSubtitleColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: StyleConsts.margin),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        locale.timeRemaining,
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: StyleConsts.textMargin),
                      Text(
                        SwapUtil.getTimeRemainingTillSwapEnd(locale, swap),
                        style: TextStyles.textSmall.copyWith(
                          color: AppColors.textSubtitleColor,
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          const CustomDivider(
            verticalMargin:
                VerticalMargin.symmetric(margin: StyleConsts.padding),
          ),
        ],
      );
    } else {
      return const Offstage();
    }
  }

  bool get userStartedSwapping =>
      (SwapUtil.isMe(swap) && swap.swapStatus == SwapStatus.senderTookCar) ||
      (!SwapUtil.isMe(swap) && swap.swapStatus == SwapStatus.receiverTookCar);
}
