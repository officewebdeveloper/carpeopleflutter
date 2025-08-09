import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/extend_status.dart';
import '../../../../core/enums/swap_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/currency_format.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/util/swap_util.dart';
import 'swap_admin_message_card.dart';
import 'swap_progress_bar.dart';

class SwapPaymentProgressBar extends StatelessWidget {
  const SwapPaymentProgressBar({
    Key? key,
    required SwapRequest? request,
    required AppLocalizations? locale,
    required bool isMe,
  })  : _request = request,
        _locale = locale,
        _isMe = isMe,
        super(key: key);

  final SwapRequest? _request;
  final AppLocalizations? _locale;
  final bool _isMe;

  @override
  Widget build(BuildContext context) {
    if (SwapUtil.isFree(_request!)) {
      return Container(
        margin: const EdgeInsetsDirectional.only(top: StyleConsts.padding),
        child: SwapUtil.hasAcceptedExtendTimeRequest(_request)
            ? SwapProgressBar(
                title: [
                    Text(
                      '${_locale!.payed} ',
                      style: TextStyles.textSmall,
                    ),
                    Text(
                      SwapUtil.extendTimeCompletedOrWaitingForOtherUserToPay(
                              _request)
                          ? '${_locale!.currency} ${addSpaces(_request!.totalCommission! + _request!.extendDaysTotalCommission!)}'
                          : "${_locale!.currency} ${addSpaces(_request!.totalCommission)}",
                      style: TextStyles.textSmallBold,
                    ),
                    Text(
                      ' ${_locale!.from} ',
                      style: TextStyles.textSmall,
                    ),
                    Text(
                      '${_locale!.currency} ${addSpaces(_request!.totalCommission! + _request!.extendDaysTotalCommission!)}',
                      style: TextStyles.textSmallBold,
                    ),
                  ],
                description: '',
                // description:
                //     '${_locale!.currency} ${addSpaces(_request!.totalCommission! + _request!.extendDaysTotalCommission!)}',
                color: AppColors.greenColor,
                percent: SwapUtil.extendTimeCompletedOrWaitingForOtherUserToPay(
                        _request)
                    ? 100
                    : (_request!.totalCommission! * 100) /
                        (_request!.totalCommission! +
                            _request!.extendDaysTotalCommission!))
            : SwapProgressBar(
                title: [
                    Text(
                      '${_locale!.payed} ',
                      style: TextStyles.textSmall,
                    ),
                    Text(
                      "${_locale!.currency} ${addSpaces((_isMe && _request!.swapStatus == SwapStatus.pendingForReceiverPay) || (!_isMe && _request!.swapStatus == SwapStatus.pendingForSenderPay) || _request!.swapStatus.index >= SwapStatus.waitingForSwap.index ? _request!.totalCommission : 0)}",
                      style: TextStyles.textSmallBold,
                    ),
                    Text(
                      ' ${_locale!.from} ',
                      style: TextStyles.textSmall,
                    ),
                    Text(
                      '${_locale!.currency} ${addSpaces(_request!.totalCommission)}',
                      style: TextStyles.textSmallBold,
                    ),
                  ],
                description: '',
                // description:
                //     '${_locale!.currency} ${addSpaces(_request!.totalCommission)}',
                color: AppColors.greenColor,
                percent: (_isMe &&
                            _request!.swapStatus ==
                                SwapStatus.pendingForReceiverPay) ||
                        (!_isMe &&
                            _request!.swapStatus ==
                                SwapStatus.pendingForSenderPay) ||
                        _request!.swapStatus.index >=
                            SwapStatus.waitingForSwap.index
                    ? 100
                    : 0),
      );
    } else {
      if (SwapUtil.myProfit(_isMe, _request)) {
        return SwapAdminMessageCard(
          _locale!.youWillReceiveIncomeInYourWalletAfterSwapIsDone,
          isInfo: true,
          request: _request,
        );
      } else {
        return Container(
          margin: const EdgeInsetsDirectional.only(top: StyleConsts.padding),
          child: SwapUtil.hasAcceptedExtendTimeRequest(_request)
              ? SwapProgressBar(
                  title: [
                      Text(
                        '${_locale!.payed} ',
                        style: TextStyles.textSmall,
                      ),
                      Text(
                        _request!.swapExtendTime!.last.extendStatus ==
                                ExtendStatus.completed
                            ? '${_locale!.currency} ${addSpaces((_request!.totalReceiverIncome!.abs() + _request!.totalCommission! + _request!.extendDaysTotalCommission! + _request!.totalReceiverExtendIncome!.abs()))}'
                            : "${_locale!.currency} ${addSpaces(_request!.totalReceiverIncome!.abs() + _request!.totalCommission!)}",
                        style: TextStyles.textSmallBold,
                      ),
                      Text(
                        ' ${_locale!.from} ',
                        style: TextStyles.textSmall,
                      ),
                      Text(
                        '${_locale!.currency} ${addSpaces((_request!.totalReceiverIncome!.abs() + _request!.totalCommission! + _request!.extendDaysTotalCommission! + _request!.totalReceiverExtendIncome!.abs()))}',
                        style: TextStyles.textSmallBold,
                      ),
                    ],
                  description: '',
                  // description: SwapUtil.myProfit(_isMe, _request)
                  //     ? '${_locale!.currency} ${addSpaces((_request!.totalReceiverIncome!.abs() - (_request!.totalCommission! + _request!.extendDaysTotalCommission!)))}'
                  //     : '${_locale!.currency} ${addSpaces((_request!.totalReceiverIncome!.abs() + _request!.totalCommission! + _request!.extendDaysTotalCommission!))}',
                  color: AppColors.greenColor,
                  percent: _request!.swapExtendTime!.last.extendStatus ==
                          ExtendStatus.completed
                      ? 100
                      : (((_request!.totalReceiverIncome!.abs() +
                                  _request!.totalCommission!) *
                              100) /
                          (_request!.totalReceiverIncome!.abs() +
                              _request!.totalCommission! +
                              _request!.extendDaysTotalCommission! +
                              _request!.totalReceiverExtendIncome!.abs()
                          // + (_request!.extendDays! *
                          //     _request!.perDayReceiverIncome!.abs())
                          )))
              : SwapProgressBar(
                  title: [
                      Text(
                        '${_locale!.payed} ',
                        style: TextStyles.textSmall,
                      ),
                      Text(
                        _request!.swapStatus.index >=
                                SwapStatus.waitingForSwap.index
                            ? _isMe
                                ? '${_locale!.currency} ${addSpaces(_request!.totalSenderIncome! > 0 ? _request!.totalSenderIncome! - _request!.totalCommission! : _request!.totalReceiverIncome! + _request!.totalCommission!)}'
                                : '${_locale!.currency} ${addSpaces(_request!.totalSenderIncome! > 0 ? _request!.totalSenderIncome! + _request!.totalCommission! : _request!.totalReceiverIncome! - _request!.totalCommission!)}'
                            : "${_locale!.currency} 0",
                        style: TextStyles.textSmallBold,
                      ),
                      Text(
                        ' ${_locale!.from} ',
                        style: TextStyles.textSmall,
                      ),
                      Text(
                        _isMe
                            ? '${_locale!.currency} ${addSpaces(_request!.totalSenderIncome! > 0 ? _request!.totalSenderIncome! - _request!.totalCommission! : _request!.totalReceiverIncome! + _request!.totalCommission!)}'
                            : '${_locale!.currency} ${addSpaces(_request!.totalSenderIncome! > 0 ? _request!.totalSenderIncome! + _request!.totalCommission! : _request!.totalReceiverIncome! - _request!.totalCommission!)}',
                        style: TextStyles.textSmallBold,
                      ),
                    ],
                  description: '',
                  // description: _isMe
                  //     ? '${_locale!.currency} ${addSpaces(_request!.totalSenderIncome! > 0 ? _request!.totalSenderIncome! - _request!.totalCommission! : _request!.totalReceiverIncome! + _request!.totalCommission!)}'
                  //     : '${_locale!.currency} ${addSpaces(_request!.totalSenderIncome! > 0 ? _request!.totalSenderIncome! + _request!.totalCommission! : _request!.totalReceiverIncome! - _request!.totalCommission!)}',
                  color: AppColors.greenColor,
                  percent: (_request!.swapStatus.index >=
                          SwapStatus.waitingForSwap.index)
                      ? 100
                      : 0),
        );
      }
    }
  }
}
