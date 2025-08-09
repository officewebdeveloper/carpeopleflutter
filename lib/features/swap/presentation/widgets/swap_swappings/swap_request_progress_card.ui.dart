import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/colors/app_colors.dart';
import '../../../../../core/enums/extend_status.dart';
import '../../../../../core/enums/swap_origin.dart';
import '../../../../../core/enums/swap_status.dart';
import '../../../../../core/styles/style_consts.dart';
import '../../../../../core/styles/text_styles.dart';
import '../../../../../core/util/currency_format.dart';
import '../../../../../core/widgets/custom_card.dart';
import '../../../../../core/widgets/custom_divider.dart';
import '../../../../../core/widgets/from_to_date_widget.dart';
import '../../../../../core/widgets/widget_view.dart';
import '../../../../home/domain/entities/car_ad.dart';
import '../../../../swap_detail/domain/util/swap_util.dart';
import '../both_cars_info.dart';
import '../main_car_image.dart';
import '../request_user_info_section.dart';
import 'swap_live_action_buttons.dart';
import 'swap_live_detail.dart';
import 'swap_request_progress_card.dart';

class SwapRequestInProgressCardView extends WidgetView<
    SwapRequestInProgressCard, SwapRequestInProgressCardController> {
  const SwapRequestInProgressCardView(
    SwapRequestInProgressCardController state, {
    Key? key,
  }) : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      child: GestureDetector(
        onTap: state.onRequestItemTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
          child: CustomCard(
            topMargin: StyleConsts.margin,
            bottomPadding: StyleConsts.mediumMargin,
            topPadding: StyleConsts.mediumMargin,
            width: double.infinity,
            decoration: StyleConsts.universalDecoration,
            children: [
              RequestUserInfoSection(
                request: widget.swapRequest,
                isMe: widget.isMe,
                swapOrigin: SwapOrigin.swapping,
              ),
              MainCarImageWidget(
                request: widget.swapRequest,
                isMe: widget.isMe,
              ),
              BothCarsInfo(
                request: widget.swapRequest,
                isMe: widget.isMe,
              ),
              const CustomDivider(
                verticalMargin: VerticalMargin.symmetric(
                  margin: StyleConsts.padding,
                ),
              ),
              SwapLiveDetail(
                locale: state.locale,
                widget: widget,
                horizontalMargin: StyleConsts.mediumMargin,
              ),
              const CustomDivider(
                verticalMargin: VerticalMargin.symmetric(
                  margin: StyleConsts.padding,
                ),
              ),
              if (!SwapUtil.isSwapEnded(widget.swapRequest, pastLastDay: true))
                _SwapProgressBars(
                  title: [
                    Text("${state.locale!.date} ", style: TextStyles.textSmall),
                    if (widget.swapRequest.fromToDates!.isNotEmpty)
                      if (SwapUtil.hasActiveExtendTimeRequest(
                          widget.swapRequest))
                        FromToDateWidget(
                          fromToDates: [
                            FromTo(
                              from: widget.swapRequest.fromToDates!.first.from,
                              id: "",
                              to: widget.swapRequest.swapExtendTime!.last
                                  .fromToDates!.to,
                            )
                          ],
                        )
                      else
                        FromToDateWidget(
                          fromToDates: widget.swapRequest.fromToDates,
                        )
                    else
                      Text(
                        state.locale!.notAvailable,
                        style: TextStyles.textSmall.copyWith(
                          color: AppColors.textSubtitleColor,
                        ),
                      ),
                  ],
                  description: SwapUtil.getSwapDaysLeft(
                    state.locale,
                    widget.swapRequest,
                  ),
                  color: AppColors.accentColor,
                  percent: SwapUtil.swapTimePercent(widget.swapRequest),
                ),
              _PaymentProgressBar(
                widget: widget,
                locale: state.locale,
              ),
              const CustomDivider(
                verticalMargin: VerticalMargin.symmetric(
                  margin: StyleConsts.padding,
                ),
              ),
              SwapLiveActionButtons(
                widget: widget,
                locale: state.locale,
                onRateSwapTap: state.onRateSwapTap,
                onSwapDetailTap: state.onSwapDetailTap,
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentProgressBar extends StatelessWidget {
  const _PaymentProgressBar({
    Key? key,
    required this.widget,
    required AppLocalizations? locale,
  })  : _locale = locale,
        super(key: key);

  final SwapRequestInProgressCard widget;
  final AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    if (SwapUtil.isFree(widget.swapRequest)) {
      return Container(
        margin: EdgeInsetsDirectional.only(
          top: SwapUtil.isSwapEnded(widget.swapRequest, pastLastDay: true) ||
                  !SwapUtil.isSwapStarted(widget.swapRequest)
              ? 0
              : StyleConsts.mediumMargin,
        ),
        child: SwapUtil.hasAcceptedExtendTimeRequest(widget.swapRequest)
            ? _SwapProgressBars(
                title: [
                    Text(
                      '${_locale!.payed} ',
                      style: TextStyles.textSmall,
                    ),
                    Text(
                      SwapUtil.extendTimeCompletedOrWaitingForOtherUserToPay(
                              widget.swapRequest)
                          ? '${_locale!.currency} ${addSpaces(widget.swapRequest.totalCommission! + widget.swapRequest.extendDaysTotalCommission!)}'
                          : "${_locale!.currency} ${addSpaces(widget.swapRequest.totalCommission)}",
                      style: TextStyles.textSmallBold,
                    ),
                    Text(
                      ' ${_locale!.from} ',
                      style: TextStyles.textSmall,
                    ),
                    Text(
                      '${_locale!.currency} ${addSpaces(widget.swapRequest.totalCommission! + widget.swapRequest.extendDaysTotalCommission!)}',
                      style: TextStyles.textSmallBold,
                    ),
                  ],
                description: '',
                //'${_locale!.currency} ${addSpaces(widget.swapRequest.totalCommission! + widget.swapRequest.extendDaysTotalCommission!)}',
                color: AppColors.greenColor,
                percent: SwapUtil.extendTimeCompletedOrWaitingForOtherUserToPay(
                        widget.swapRequest)
                    ? 100
                    : (widget.swapRequest.totalCommission! * 100) /
                        (widget.swapRequest.totalCommission! +
                            widget.swapRequest.extendDaysTotalCommission!))
            : _SwapProgressBars(
                title: [
                    Text(
                      '${_locale!.payed} ',
                      style: TextStyles.textSmall,
                    ),
                    Text(
                      "${_locale!.currency} ${addSpaces((widget.isMe && widget.swapRequest.swapStatus == SwapStatus.pendingForReceiverPay) || (!widget.isMe && widget.swapRequest.swapStatus == SwapStatus.pendingForSenderPay) || widget.swapRequest.swapStatus.index >= SwapStatus.waitingForSwap.index ? widget.swapRequest.totalCommission : 0)}",
                      style: TextStyles.textSmallBold,
                    ),
                    Text(
                      ' ${_locale!.from} ',
                      style: TextStyles.textSmall,
                    ),
                    Text(
                      '${_locale!.currency} ${addSpaces(widget.swapRequest.totalCommission)}',
                      style: TextStyles.textSmallBold,
                    ),
                  ],
                description:
                    '', //'${_locale!.currency} ${addSpaces(widget.swapRequest.totalCommission)}',
                color: AppColors.greenColor,
                percent: (widget.isMe &&
                            widget.swapRequest.swapStatus ==
                                SwapStatus.pendingForReceiverPay) ||
                        (!widget.isMe &&
                            widget.swapRequest.swapStatus ==
                                SwapStatus.pendingForSenderPay) ||
                        widget.swapRequest.swapStatus.index >=
                            SwapStatus.waitingForSwap.index
                    ? 100
                    : 0),
      );
    } else {
      if (SwapUtil.myProfit(widget.isMe, widget.swapRequest)) {
        return _AdminMessageCard(
            widget: widget,
            message: _locale!.youWillReceiveIncomeInYourWalletAfterSwapIsDone,
            isInfo: true);
      } else {
        return Container(
          margin: EdgeInsetsDirectional.only(
              top:
                  SwapUtil.isSwapEnded(widget.swapRequest, pastLastDay: true) ||
                          !SwapUtil.isSwapStarted(widget.swapRequest)
                      ? 0
                      : StyleConsts.padding,
              bottom: 0),
          child: SwapUtil.hasAcceptedExtendTimeRequest(widget.swapRequest)
              ? _SwapProgressBars(
                  title: [
                      Text(
                        '${_locale!.payed} ',
                        style: TextStyles.textSmall,
                      ),
                      Text(
                        widget.swapRequest.swapExtendTime!.last.extendStatus ==
                                ExtendStatus.completed
                            ? '${_locale!.currency} ${addSpaces((widget.swapRequest.totalReceiverIncome!.abs() + widget.swapRequest.totalCommission! + widget.swapRequest.extendDaysTotalCommission! + widget.swapRequest.totalReceiverExtendIncome!.abs()))}'
                            : "${_locale!.currency} ${addSpaces(widget.swapRequest.totalReceiverIncome!.abs() + widget.swapRequest.totalCommission!)}",
                        style: TextStyles.textSmallBold,
                      ),
                      Text(
                        ' ${_locale!.from} ',
                        style: TextStyles.textSmall,
                      ),
                      Text(
                        '${_locale!.currency} ${addSpaces((widget.swapRequest.totalReceiverIncome!.abs() + widget.swapRequest.totalCommission! + widget.swapRequest.extendDaysTotalCommission! + widget.swapRequest.totalReceiverExtendIncome!.abs()))}',
                        style: TextStyles.textSmallBold,
                      ),
                    ],
                  description: '',
                  // SwapUtil.myProfit(widget.isMe, widget.swapRequest)
                  //     ? '${_locale!.currency} ${addSpaces((widget.swapRequest.totalReceiverIncome!.abs() - (widget.swapRequest.totalCommission! + widget.swapRequest.extendDaysTotalCommission!)))}'
                  //     : '${_locale!.currency} ${addSpaces((widget.swapRequest.totalReceiverIncome!.abs() + widget.swapRequest.totalCommission! + widget.swapRequest.extendDaysTotalCommission!))}',
                  color: AppColors.greenColor,
                  percent: widget
                              .swapRequest.swapExtendTime!.last.extendStatus ==
                          ExtendStatus.completed
                      ? 100
                      : (((widget.swapRequest.totalReceiverIncome!.abs() +
                                  widget.swapRequest.totalCommission!) *
                              100) /
                          (widget.swapRequest.totalReceiverIncome!.abs() +
                              widget.swapRequest.totalCommission! +
                              widget.swapRequest.extendDaysTotalCommission! +
                              widget.swapRequest.totalReceiverExtendIncome!
                                  .abs()
                          // + (widget.swapRequest.extendDays! *
                          //     widget.swapRequest.perDayReceiverIncome!.abs())
                          )))
              : _SwapProgressBars(
                  title: [
                      Text(
                        '${_locale!.payed} ',
                        style: TextStyles.textSmall,
                      ),
                      Text(
                        widget.swapRequest.swapStatus.index >=
                                SwapStatus.waitingForSwap.index
                            ? widget.isMe
                                ? '${_locale!.currency} ${addSpaces(widget.swapRequest.totalSenderIncome! > 0 ? widget.swapRequest.totalSenderIncome! - widget.swapRequest.totalCommission! : widget.swapRequest.totalReceiverIncome! + widget.swapRequest.totalCommission!)}'
                                : '${_locale!.currency} ${addSpaces(widget.swapRequest.totalSenderIncome! > 0 ? widget.swapRequest.totalSenderIncome! + widget.swapRequest.totalCommission! : widget.swapRequest.totalReceiverIncome! - widget.swapRequest.totalCommission!)}'
                            : "${_locale!.currency} 0",
                        style: TextStyles.textSmallBold,
                      ),
                      Text(
                        ' ${_locale!.from} ',
                        style: TextStyles.textSmall,
                      ),
                      Text(
                        widget.isMe
                            ? '${_locale!.currency} ${addSpaces(widget.swapRequest.totalSenderIncome! > 0 ? widget.swapRequest.totalSenderIncome! - widget.swapRequest.totalCommission! : widget.swapRequest.totalReceiverIncome! + widget.swapRequest.totalCommission!)}'
                            : '${_locale!.currency} ${addSpaces(widget.swapRequest.totalSenderIncome! > 0 ? widget.swapRequest.totalSenderIncome! + widget.swapRequest.totalCommission! : widget.swapRequest.totalReceiverIncome! - widget.swapRequest.totalCommission!)}',
                        style: TextStyles.textSmallBold,
                      ),
                    ],
                  description: '',
                  // widget.isMe
                  //     ? '${_locale!.currency} ${addSpaces(widget.swapRequest.totalSenderIncome! > 0 ? widget.swapRequest.totalSenderIncome! - widget.swapRequest.totalCommission! : widget.swapRequest.totalReceiverIncome! + widget.swapRequest.totalCommission!)}'
                  //     : '${_locale!.currency} ${addSpaces(widget.swapRequest.totalSenderIncome! > 0 ? widget.swapRequest.totalSenderIncome! + widget.swapRequest.totalCommission! : widget.swapRequest.totalReceiverIncome! - widget.swapRequest.totalCommission!)}',
                  color: AppColors.greenColor,
                  percent: (widget.swapRequest.swapStatus.index >=
                          SwapStatus.waitingForSwap.index)
                      ? 100
                      : 0),
        );
      }
    }
  }
}

class _AdminMessageCard extends StatelessWidget {
  const _AdminMessageCard({
    Key? key,
    required this.widget,
    required this.message,
    required this.isInfo,
  }) : super(key: key);

  final SwapRequestInProgressCard widget;
  final String message;
  final bool isInfo;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.only(
        top: SwapUtil.isSwapEnded(widget.swapRequest, pastLastDay: true) ||
                !SwapUtil.isSwapStarted(widget.swapRequest)
            ? 0
            : StyleConsts.padding,
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: Card(
        color: widget.swapRequest.swapStatus != SwapStatus.complete
            ? Colors.white
            : AppColors.greenColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
          side: const BorderSide(
            color: Color(0xffE4E2E2),
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(StyleConsts.mediumMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                AppLocalizations.of(context)!.swappy,
                style: TextStyles.textSmallBold.copyWith(
                  color: isInfo
                      ? AppColors.textSubtitleColor
                      : widget.swapRequest.swapStatus == SwapStatus.complete
                          ? AppColors.textTitleColor
                          : Colors.white,
                ),
              ),
              Container(
                margin: const EdgeInsetsDirectional.only(
                    top: StyleConsts.textMargin),
                child: Text(
                  message,
                  style: TextStyles.textSmall.copyWith(
                    color: isInfo
                        ? AppColors.textSubtitleColor
                        : widget.swapRequest.swapStatus == SwapStatus.complete
                            ? AppColors.textSubtitleColor
                            : Colors.white,
                  ),
                  textAlign: TextAlign.justify,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _SwapProgressBars extends StatelessWidget {
  const _SwapProgressBars({
    Key? key,
    required this.title,
    required this.description,
    required this.color,
    required this.percent,
  }) : super(key: key);

  final List<Widget> title;
  final String description;
  final Color color;
  final double percent;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: StyleConsts.mediumMargin,
      ),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Row(
                  children: title,
                ),
              ),
              Text(
                description,
                style: TextStyles.textExtraSmallBold.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSubtitleColor,
                ),
              )
            ],
          ),
          Container(
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.padding,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: [
                    Container(
                      height: 6,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: const Color(0xfff5f5f5),
                      ),
                    ),
                    Container(
                      height: 6,
                      width: (constraints.maxWidth / 100) * percent,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: color,
                      ),
                    )
                  ],
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
