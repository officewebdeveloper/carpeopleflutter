import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/credit_card_formatter.dart';
import '../../../../core/util/currency_format.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../domain/entities/withdraw.dart';

class WithdrawHistoryItem extends StatelessWidget {
  final int index;
  final Withdraw withdraw;

  const WithdrawHistoryItem({
    Key? key,
    required this.index,
    required this.withdraw,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Align(
      child: Container(
        width: double.infinity,
        margin: const EdgeInsetsDirectional.only(
          bottom: StyleConsts.margin,
          start: StyleConsts.margin,
          end: StyleConsts.margin,
        ),
        decoration: StyleConsts.universalDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: StyleConsts.mediumMargin),
            Row(
              children: <Widget>[
                const SizedBox(width: StyleConsts.mediumMargin),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        locale.creditCard,
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        starCreditCard(withdraw.creditCard!.cardNumber!),
                        style: TextStyles.textSmall.copyWith(
                          color: AppColors.textSubtitleColor,
                        ),
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        locale.amount,
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${locale.currency} ${addSpaces(withdraw.amount)}',
                        style: TextStyles.textSmall
                            .copyWith(color: AppColors.textSubtitleColor),
                      )
                    ],
                  ),
                ),
                const SizedBox(width: StyleConsts.mediumMargin),
              ],
            ),
            const CustomDivider(
              verticalMargin:
                  VerticalMargin.symmetric(margin: StyleConsts.padding),
            ),
            Row(
              children: <Widget>[
                const SizedBox(width: StyleConsts.mediumMargin),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        locale.transactionTime,
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        TimeUtil.getWithdrawTime(withdraw.created!),
                        style: TextStyles.textSmall
                            .copyWith(color: AppColors.textSubtitleColor),
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        margin: const EdgeInsetsDirectional.only(bottom: 6),
                        child: Text(
                          locale.status,
                          style: TextStyles.textMediumBold,
                        ),
                      ),
                      Text(
                        withdraw.withdrawStatus.displayTitle(locale),
                        style: TextStyles.textSmall
                            .copyWith(color: withdraw.withdrawStatus.getColor),
                      )
                    ],
                  ),
                ),
                const SizedBox(width: StyleConsts.mediumMargin),
              ],
            ),
            const SizedBox(height: StyleConsts.mediumMargin),
          ],
        ),
      ),
    );
  }
}
