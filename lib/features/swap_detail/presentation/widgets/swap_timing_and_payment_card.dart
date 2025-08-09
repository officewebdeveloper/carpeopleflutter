import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/swap_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/car_detail_util.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/from_to_date_widget.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/util/swap_util.dart';
import 'swap_admin_message_card.dart';
import 'swap_extend_payment_button.dart';
import 'swap_is_done_button.dart';
import 'swap_main_button.dart';
import 'swap_payment_button.dart';
import 'swap_payment_progress_bar.dart';
import 'swap_progress_bar.dart';
import 'swap_rate_button.dart';

class SwapTimingAndPaymentCard extends StatelessWidget {
  const SwapTimingAndPaymentCard({
    Key? key,
    required bool? isFromSwappedCars,
    required AppLocalizations? locale,
    required SwapRequest? request,
    required bool isMe,
    required bool isTherePaymentButton,
    required bool isThereMainButton,
    required bool isThereDoneButton,
    required bool isThereExtendPaymentButton,
    required this.updatePaymentButtonStatus,
    required this.updateExtendPaymentButtonStatus,
    required this.updateMainButtonStatus,
    required this.updateDoneButtonStatus,
    required this.showRateButton,
  })  : _isFromSwappedCars = isFromSwappedCars,
        _locale = locale,
        _request = request,
        _isMe = isMe,
        _isTherePaymentButton = isTherePaymentButton,
        _isThereMainButton = isThereMainButton,
        _isThereDoneButton = isThereDoneButton,
        _isThereExtendPaymentButton = isThereExtendPaymentButton,
        super(key: key);

  final bool showRateButton;
  final Function(bool status) updateDoneButtonStatus;
  final Function(bool status) updateExtendPaymentButtonStatus;
  final Function(bool status) updateMainButtonStatus;
  final Function(bool status) updatePaymentButtonStatus;

  final bool? _isFromSwappedCars;
  final bool _isMe;
  final bool _isThereDoneButton;
  final bool _isThereExtendPaymentButton;
  final bool _isThereMainButton;
  final bool _isTherePaymentButton;
  final AppLocalizations? _locale;
  final SwapRequest? _request;

  bool get showButtons {
    return _isTherePaymentButton ||
        _isThereMainButton ||
        _isThereDoneButton ||
        _isThereExtendPaymentButton;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
      child: CustomCard(
        bottomPadding: _isFromSwappedCars! ? StyleConsts.mediumMargin : 0,
        width: double.infinity,
        decoration: StyleConsts.universalDecoration,
        children: [
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
            ),
            child: Text(
              _locale!.timingAndPayment,
              style: TextStyles.textMediumBold.copyWith(
                fontSize: 16,
              ),
            ),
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
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        _locale!.swapStatus,
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: StyleConsts.textMargin),
                      Text(
                        _request!.swapStatus.displayTitle(
                          _locale,
                          _isMe,
                          _request!,
                        ),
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
                        _request!.status! < SwapStatus.swapping.index
                            ? _locale!.preferredPickupTime
                            : _locale!.preferredReturnTime,
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: StyleConsts.textMargin),
                      Text(
                        CarDetailUtil.swapTimeString(
                          _locale!,
                          _request!.receiverSwapAdReq!.fromToTime!,
                        ),
                        style: TextStyles.textSmall.copyWith(
                          color: AppColors.textSubtitleColor,
                        ),
                      ),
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
                        _request!.status! < SwapStatus.swapping.index
                            ? _locale!.requestDate
                            : _locale!.swapDates,
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: StyleConsts.textMargin),
                      if (_request!.fromToDates!.isNotEmpty)
                        FromToDateWidget(
                          fromToDates:
                              SwapUtil.hasActiveExtendTimeRequest(_request)
                                  ? [
                                      FromTo(
                                        from: _request!.fromToDates!.first.from,
                                        id: '',
                                        to: _request!.swapExtendTime!.last
                                            .fromToDates!.to,
                                      )
                                    ]
                                  : _request!.fromToDates,
                        )
                      else
                        Text(
                          _locale!.notAvailable,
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
                        _locale!.totalDays,
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: StyleConsts.textMargin),
                      Text(
                        SwapUtil.hasActiveExtendTimeRequest(_request)
                            ? '${_request!.totalDays} ${_locale!.day}'
                            : '${_request!.swapDays} ${_locale!.day}',
                        style: TextStyles.textSmall.copyWith(
                          color: AppColors.textSubtitleColor,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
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
                        SwapUtil.swapDailyTitle(_locale!, _isMe, _request),
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: StyleConsts.textMargin),
                      Text(
                        SwapUtil.swapDailyValue(_locale!, _isMe, _request),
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
                        SwapUtil.swapTotalAmountTitle(_locale, _isMe, _request),
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: StyleConsts.textMargin),
                      Text(
                        SwapUtil.swapTotalAmountValue(_locale, _isMe, _request),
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
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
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
                        _locale!.swappyCommission,
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: StyleConsts.textMargin),
                      Text(
                        SwapUtil.swapCommissionAmount(_locale, _isMe, _request),
                        style: TextStyles.textSmall.copyWith(
                          color: AppColors.textSubtitleColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: <Widget>[
              CustomDivider(
                verticalMargin: VerticalMargin(
                  top: StyleConsts.padding,
                  bottom: !SwapUtil.isSwapEnded(_request!)
                      ? StyleConsts.padding
                      : 0,
                ),
              ),
              if (!SwapUtil.isSwapEnded(_request!, pastLastDay: true))
                SwapProgressBar(
                  title: [
                    Text("${_locale!.date} ", style: TextStyles.textSmall),
                    if (_request!.fromToDates!.isNotEmpty)
                      if (SwapUtil.hasActiveExtendTimeRequest(_request))
                        FromToDateWidget(
                          fromToDates: [
                            FromTo(
                              from: _request!.fromToDates!.first.from,
                              id: "",
                              to: _request!
                                  .swapExtendTime!.last.fromToDates!.to,
                            )
                          ],
                        )
                      else
                        FromToDateWidget(
                          fromToDates: _request!.fromToDates,
                        )
                    else
                      Text(
                        _locale!.notAvailable,
                        style: TextStyles.textSmall
                            .copyWith(color: AppColors.textSubtitleColor),
                      ),
                  ],
                  description: SwapUtil.getSwapDaysLeft(_locale, _request!),
                  color: AppColors.accentColor,
                  percent: SwapUtil.swapTimePercent(_request),
                ),
              SwapPaymentProgressBar(
                request: _request,
                locale: _locale,
                isMe: _isMe,
              ),
              if (_request!.swapStatus.index <= SwapStatus.refused.index)
                const SizedBox(height: StyleConsts.padding),
              if (!_isFromSwappedCars! &&
                  _request!.swapStatus == SwapStatus.complete &&
                  SwapUtil.myProfit(_isMe, _request))
                SwapAdminMessageCard(
                  _locale!.yourIncomeIsTransferredToYourWallet,
                  request: _request,
                  isInfo: false,
                ),
              if (!_isFromSwappedCars! &&
                  _request!.swapStatus.index > SwapStatus.refused.index)
                if (showButtons)
                  const CustomDivider(
                    verticalMargin: VerticalMargin.symmetric(
                      margin: StyleConsts.padding,
                    ),
                  ),
              if (!showButtons) const SizedBox(height: StyleConsts.padding),
              if (!_isFromSwappedCars!)
                Column(
                  children: <Widget>[
                    SwapPaymentButton(
                      request: _request,
                      isMe: _isMe,
                      locale: _locale,
                      updateButtonStatus: updatePaymentButtonStatus,
                    ),
                    SwapExtendPaymentButton(
                      request: _request,
                      isMe: _isMe,
                      locale: _locale,
                      updateShowStatus: updateExtendPaymentButtonStatus,
                    ),
                    SwapMainButton(
                      isMe: _isMe,
                      request: _request,
                      locale: _locale,
                      updateButtonStatus: updateMainButtonStatus,
                    ),
                    SwapIsDoneButton(
                      request: _request,
                      isMe: _isMe,
                      locale: _locale,
                      updateButtonStatus: updateDoneButtonStatus,
                    ),
                  ],
                ),
              if (_request!.swapStatus == SwapStatus.complete && showRateButton)
                SwapRateButton(
                  request: _request,
                  isMe: _isMe,
                  locale: _locale,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
