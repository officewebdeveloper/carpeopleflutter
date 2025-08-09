import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../../core/colors/app_colors.dart';
import '../../../../../core/enums/payment_type.dart';
import '../../../../../core/enums/swap_status.dart';
import '../../../../../core/styles/style_consts.dart';
import '../../../../../core/util/app_util.dart';
import '../../../../../core/util/currency_format.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../../core/util/time_util.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../payment/presentation/pages/payment_page.dart';
import '../../../../swap_detail/domain/util/swap_util.dart';
import '../../../../swap_detail/presentation/bloc/take_operation_bloc.dart';
import '../../../../swap_detail/presentation/widgets/confirm_swap_rules_bottom_sheet.dart';
import '../../../../swap_detail/presentation/widgets/extend_time_date_picker_dialog.dart';
import '../../bloc/swap_live_bloc.dart';
import 'swap_request_progress_card.dart';

class SwapLiveActionButtons extends StatelessWidget {
  const SwapLiveActionButtons({
    Key? key,
    required this.widget,
    required this.locale,
    required this.onRateSwapTap,
    required this.onSwapDetailTap,
  }) : super(key: key);

  final SwapRequestInProgressCard widget;
  final AppLocalizations? locale;
  final VoidCallback onRateSwapTap;
  final VoidCallback onSwapDetailTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Column(
          children: <Widget>[
            _PaymentButton(
              widget: widget,
              locale: locale,
            ),
            _ExtendPaymentButton(
              locale: locale,
              widget: widget,
            ),
            _MainButton(
              widget: widget,
              locale: locale,
            ),
            _SwappingIsDoneButton(
              widget: widget,
              locale: locale,
            ),
            // if (widget.swapRequest.swapStatus == SwapStatus.complete &&
            //     !SwapUtil.isRated(widget.isMe, widget.swapRequest))
            //   CustomButton(
            //     onTap: onRateSwapTap,
            //     title: locale!.rateThisSwap,
            //     width: double.infinity,
            //     margin: const EdgeInsetsDirectional.only(
            //       bottom: StyleConsts.padding,
            //       start: StyleConsts.mediumMargin,
            //       end: StyleConsts.mediumMargin,
            //     ),
            //   ),
            CustomButton(
              onTap: onSwapDetailTap,
              title: locale!.swapDetail,
              width: double.maxFinite,
              margin: const EdgeInsetsDirectional.only(
                start: StyleConsts.mediumMargin,
                end: StyleConsts.mediumMargin,
              ),
              color: AppColors.lightButtonBG,
              textColor: AppColors.textSubtitleColor,
            ),
          ],
        )
      ],
    );
  }
}

class _SwappingIsDoneButton extends StatelessWidget {
  const _SwappingIsDoneButton({
    Key? key,
    required this.widget,
    required this.locale,
  }) : super(key: key);

  final SwapRequestInProgressCard widget;
  final AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    if (SwapUtil.isSwapEnded(widget.swapRequest) &&
        widget.swapRequest.swapStatus != SwapStatus.complete) {
      if (widget.swapRequest.swapStatus == SwapStatus.swapping) {
        return CustomButton(
          onTap: () {
            showMaterialModalBottomSheet(
              context: context,
              backgroundColor: Colors.transparent,
              builder: (_) => ConfirmSwapRulesBottomSheet(
                swap: widget.swapRequest,
                onSubmit: () {
                  Navigator.pop(context);
                  if (widget.isMe) {
                    AppUtil.showLoading(context);
                    context.read<TakeOperationBloc>().add(PostTakeBackEvent(
                          widget.swapRequest.id,
                          widget.swapRequest.senderSwapAdReq!.user!.id,
                          widget.swapRequest,
                        ));
                  } else {
                    AppUtil.showLoading(context);
                    context.read<TakeOperationBloc>().add(PostTakeBackEvent(
                          widget.swapRequest.id,
                          widget.swapRequest.receiverSwapAdReq!.user!.id,
                          widget.swapRequest,
                        ));
                  }
                },
              ),
            );
          },
          title: locale!.swappingIsDone,
          width: double.infinity,
          margin: const EdgeInsetsDirectional.only(
            bottom: StyleConsts.padding,
            start: StyleConsts.mediumMargin,
            end: StyleConsts.mediumMargin,
          ),
          color: AppColors.greenColor,
        );
      } else if ((widget.isMe &&
          widget.swapRequest.swapStatus == SwapStatus.receiverTookCarBack)) {
        return CustomButton(
          onTap: () {
            showMaterialModalBottomSheet(
              context: context,
              backgroundColor: Colors.transparent,
              builder: (_) => ConfirmSwapRulesBottomSheet(
                swap: widget.swapRequest,
                onSubmit: () {
                  Navigator.pop(context);
                  AppUtil.showLoading(context);
                  context.read<TakeOperationBloc>().add(PostTakeBackEvent(
                      widget.swapRequest.id,
                      widget.swapRequest.senderSwapAdReq!.user!.id,
                      widget.swapRequest));
                },
              ),
            );
          },
          title: locale!.swappingIsDone,
          width: double.infinity,
          margin: const EdgeInsetsDirectional.only(
            bottom: StyleConsts.padding,
            start: StyleConsts.mediumMargin,
            end: StyleConsts.mediumMargin,
          ),
          color: AppColors.greenColor,
        );
      } else if ((!widget.isMe &&
          widget.swapRequest.swapStatus == SwapStatus.senderTookCarBack)) {
        return CustomButton(
          onTap: () {
            showMaterialModalBottomSheet(
              context: context,
              backgroundColor: Colors.transparent,
              builder: (_) => ConfirmSwapRulesBottomSheet(
                swap: widget.swapRequest,
                onSubmit: () {
                  Navigator.pop(context);
                  AppUtil.showLoading(context);
                  context.read<TakeOperationBloc>().add(PostTakeBackEvent(
                      widget.swapRequest.id,
                      widget.swapRequest.receiverSwapAdReq!.user!.id,
                      widget.swapRequest));
                },
              ),
            );
          },
          title: locale!.swappingIsDone,
          width: double.infinity,
          margin: const EdgeInsetsDirectional.only(
            bottom: StyleConsts.padding,
            start: StyleConsts.mediumMargin,
            end: StyleConsts.mediumMargin,
          ),
          color: AppColors.greenColor,
        );
      } else {
        return const Offstage();
      }
    } else {
      return const Offstage();
    }
  }
}

class _MainButton extends StatelessWidget {
  const _MainButton({
    Key? key,
    required this.widget,
    required this.locale,
  }) : super(key: key);

  final SwapRequestInProgressCard widget;
  final AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    if (widget.isMe &&
        (widget.swapRequest.swapStatus == SwapStatus.waitingForSwap ||
            widget.swapRequest.swapStatus == SwapStatus.receiverTookCar) &&
        SwapUtil.isSwapStartTime(widget.swapRequest, widget.isMe)) {
      return CustomButton(
        onTap: () {
          AppUtil.showLoading(context);
          context.read<TakeOperationBloc>().add(PostTakeEvent(
                context,
                widget.swapRequest.id,
                widget.swapRequest.senderSwapAdReq!.user!.id,
              ));
        },
        title: locale!.startSwapping,
        width: double.infinity,
        margin: const EdgeInsetsDirectional.only(
          bottom: StyleConsts.padding,
          start: StyleConsts.mediumMargin,
          end: StyleConsts.mediumMargin,
        ),
      );
    } else if ((!widget.isMe &&
        (widget.swapRequest.swapStatus == SwapStatus.waitingForSwap ||
            widget.swapRequest.swapStatus == SwapStatus.senderTookCar) &&
        SwapUtil.isSwapStartTime(widget.swapRequest, widget.isMe))) {
      return CustomButton(
        onTap: () {
          AppUtil.showLoading(context);
          context.read<TakeOperationBloc>().add(PostTakeEvent(
                context,
                widget.swapRequest.id,
                widget.swapRequest.receiverSwapAdReq!.user!.id,
              ));
        },
        title: locale!.startSwapping,
        width: double.infinity,
        height: StyleConsts.buttonHeight,
        margin: const EdgeInsetsDirectional.only(
          bottom: StyleConsts.padding,
          start: StyleConsts.mediumMargin,
          end: StyleConsts.mediumMargin,
        ),
      );
    } else if (SwapUtil.canSendExt(widget.isMe, widget.swapRequest)) {
      return CustomButton(
        onTap: () {
          showMaterialModalBottomSheet(
            backgroundColor: Colors.transparent,
            context: context,
            builder: (context) => ExtendTimeDatePickerBottomSheet(
              endDate: widget.swapRequest
                  .fromToDates![widget.swapRequest.fromToDates!.length - 1].to,
              userId: widget.isMe
                  ? widget.swapRequest.senderSwapAdReq!.user!.id
                  : widget.swapRequest.receiverSwapAdReq!.user!.id,
              receiverUserId: !widget.isMe
                  ? widget.swapRequest.senderSwapAdReq!.user!.id
                  : widget.swapRequest.receiverSwapAdReq!.user!.id,
              swapId: widget.swapRequest.id,
            ),
          );
        },
        title: locale!.extendTime,
        width: double.infinity,
        height: StyleConsts.buttonHeight,
        margin: const EdgeInsetsDirectional.only(
          bottom: StyleConsts.padding,
          start: StyleConsts.mediumMargin,
          end: StyleConsts.mediumMargin,
        ),
      );
    } else {
      return const Offstage();
    }
  }
}

class _PaymentButton extends StatelessWidget {
  const _PaymentButton({
    Key? key,
    required this.widget,
    required this.locale,
  }) : super(key: key);

  final SwapRequestInProgressCard widget;
  final AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    if (!SwapUtil.isSwapEnded(widget.swapRequest) &&
        TimeUtil.fullDateHours(DateTime.now().subtract(const Duration(days: 1)))
            .isBefore(widget.swapRequest.fromToDates!.first.from!)) {
      if (!SwapUtil.isFree(widget.swapRequest)) {
        if (SwapUtil.isSenderPay(widget.isMe, widget.swapRequest) ||
            SwapUtil.isReceiverPay(widget.isMe, widget.swapRequest)) {
          return CustomButton(
            onTap: () {
              if (SwapUtil.isSenderPay(widget.isMe, widget.swapRequest)) {
                Navigator.of(context)
                    .pushNamed(PaymentPage.routeName, arguments: {
                  "swapId": widget.swapRequest.id,
                  "swapCost": SwapUtil.myProfit(widget.isMe, widget.swapRequest)
                      ? 0
                      : widget.swapRequest.totalReceiverIncome!.abs(),
                  "insuranceAndService": widget.swapRequest.totalCommission,
                  "extendId": "",
                  "kind": PaymentType.swap,
                }).then((value) {
                  context
                      .read<SwapLiveBloc>()
                      .add(GetSwapLiveEvent(controller.getUserId));
                });
              } else if (SwapUtil.isReceiverPay(
                  widget.isMe, widget.swapRequest)) {
                Navigator.of(context)
                    .pushNamed(PaymentPage.routeName, arguments: {
                  "swapId": widget.swapRequest.id,
                  "swapCost": SwapUtil.myProfit(widget.isMe, widget.swapRequest)
                      ? 0
                      : widget.swapRequest.totalSenderIncome!.abs(),
                  "insuranceAndService": widget.swapRequest.totalCommission,
                  "extendId": "",
                  "kind": PaymentType.swap,
                }).then((value) {
                  context
                      .read<SwapLiveBloc>()
                      .add(GetSwapLiveEvent(controller.getUserId));
                });
              }
            },
            title:
                '${locale!.pay} ${locale!.currency} ${addSpaces(SwapUtil.getPaymentAmount(widget.isMe, widget.swapRequest))}',
            width: double.infinity,
            height: StyleConsts.buttonHeight,
            color: AppColors.greenColor,
            margin: const EdgeInsetsDirectional.only(
              bottom: StyleConsts.padding,
              start: StyleConsts.mediumMargin,
              end: StyleConsts.mediumMargin,
            ),
          );
        } else {
          return const Offstage();
        }
      } else {
        if ((SwapUtil.isSenderPayComm(widget.isMe, widget.swapRequest) ||
            SwapUtil.isReceiverPayComm(widget.isMe, widget.swapRequest))) {
          return CustomButton(
            onTap: () {
              if (SwapUtil.isSenderPayComm(widget.isMe, widget.swapRequest)) {
                Navigator.of(context)
                    .pushNamed(PaymentPage.routeName, arguments: {
                  "swapId": widget.swapRequest.id,
                  "swapCost": 0,
                  "insuranceAndService": widget.swapRequest.totalCommission,
                  "extendId": "",
                  "kind": PaymentType.swap,
                }).then((value) {
                  context.read<SwapLiveBloc>().add(GetSwapLiveEvent(
                        controller.getUserId,
                      ));
                });
              } else if (SwapUtil.isReceiverPayComm(
                  widget.isMe, widget.swapRequest)) {
                Navigator.of(context)
                    .pushNamed(PaymentPage.routeName, arguments: {
                  "swapId": widget.swapRequest.id,
                  "swapCost": 0,
                  "insuranceAndService": widget.swapRequest.totalCommission,
                  "extendId": "",
                  "kind": PaymentType.swap,
                }).then((value) {
                  context
                      .read<SwapLiveBloc>()
                      .add(GetSwapLiveEvent(controller.getUserId));
                });
              }
            },
            title:
                '${locale!.pay} ${locale!.currency} ${addSpaces(widget.swapRequest.totalCommission)}',
            width: double.infinity,
            height: StyleConsts.buttonHeight,
            color: AppColors.greenColor,
            margin: const EdgeInsetsDirectional.only(
              bottom: StyleConsts.padding,
              start: StyleConsts.mediumMargin,
              end: StyleConsts.mediumMargin,
            ),
          );
        } else {
          return const Offstage();
        }
      }
    } else {
      return const Offstage();
    }
  }
}

class _ExtendPaymentButton extends StatelessWidget {
  const _ExtendPaymentButton({
    Key? key,
    required this.locale,
    required this.widget,
  }) : super(key: key);

  final AppLocalizations? locale;
  final SwapRequestInProgressCard widget;

  @override
  Widget build(BuildContext context) {
    if (SwapUtil.extendTimeIsAccepted(widget.swapRequest) &&
        !TimeUtil.zeroDateHours(DateTime.now()).isAfter(TimeUtil.fullDateHours(
            widget.swapRequest.swapExtendTime!.last.fromToDates!.to!))) {
      if (!SwapUtil.isSwapEnded(widget.swapRequest)) {
        if (!SwapUtil.isFree(widget.swapRequest)) {
          if (SwapUtil.isExtendSenderPay(widget.isMe, widget.swapRequest) ||
              SwapUtil.isExtendReceiverPay(widget.isMe, widget.swapRequest)) {
            return CustomButton(
              onTap: () {
                if (SwapUtil.isExtendSenderPay(
                    widget.isMe, widget.swapRequest)) {
                  Navigator.of(context)
                      .pushNamed(PaymentPage.routeName, arguments: {
                    "swapId": "",
                    "swapCost":
                        SwapUtil.myProfit(widget.isMe, widget.swapRequest)
                            ? 0
                            : (widget.swapRequest.extendDays! *
                                widget.swapRequest.perDayReceiverIncome!.abs()),
                    "insuranceAndService":
                        widget.swapRequest.extendDaysTotalCommission,
                    "extendId": widget.swapRequest.swapExtendTime!.last.id,
                    "kind": PaymentType.extendTime,
                  }).then((value) {
                    context
                        .read<SwapLiveBloc>()
                        .add(GetSwapLiveEvent(controller.getUserId));
                  });
                } else if (SwapUtil.isExtendReceiverPay(
                    widget.isMe, widget.swapRequest)) {
                  Navigator.of(context)
                      .pushNamed(PaymentPage.routeName, arguments: {
                    "swapId": "",
                    "swapCost":
                        SwapUtil.myProfit(widget.isMe, widget.swapRequest)
                            ? 0
                            : (widget.swapRequest.extendDays! *
                                widget.swapRequest.perDaySenderIncome!.abs()),
                    "insuranceAndService":
                        widget.swapRequest.extendDaysTotalCommission,
                    "extendId": widget.swapRequest.swapExtendTime!.last.id,
                    "kind": PaymentType.extendTime,
                  }).then((value) {
                    context
                        .read<SwapLiveBloc>()
                        .add(GetSwapLiveEvent(controller.getUserId));
                  });
                }
              },
              title:
                  '${locale!.pay} ${locale!.currency} ${addSpaces(SwapUtil.getPaymentAmountExtend(widget.isMe, widget.swapRequest))}',
              width: double.infinity,
              height: StyleConsts.buttonHeight,
              color: AppColors.greenColor,
              margin: const EdgeInsetsDirectional.only(
                bottom: StyleConsts.padding,
                start: StyleConsts.mediumMargin,
                end: StyleConsts.mediumMargin,
              ),
            );
          } else {
            return const Offstage();
          }
        } else {
          if ((SwapUtil.isExtendSenderPayComm(
                  widget.isMe, widget.swapRequest) ||
              SwapUtil.isExtendReceiverPayComm(
                  widget.isMe, widget.swapRequest))) {
            return CustomButton(
              onTap: () {
                if (SwapUtil.isExtendSenderPayComm(
                    widget.isMe, widget.swapRequest)) {
                  Navigator.of(context)
                      .pushNamed(PaymentPage.routeName, arguments: {
                    "swapId": "",
                    "swapCost": 0,
                    "insuranceAndService":
                        widget.swapRequest.extendDaysTotalCommission,
                    "extendId": widget.swapRequest.swapExtendTime!.last.id,
                    "kind": PaymentType.extendTime,
                  }).then((value) {
                    context
                        .read<SwapLiveBloc>()
                        .add(GetSwapLiveEvent(controller.getUserId));
                  });
                } else if (SwapUtil.isExtendReceiverPayComm(
                    widget.isMe, widget.swapRequest)) {
                  Navigator.of(context)
                      .pushNamed(PaymentPage.routeName, arguments: {
                    "swapId": "",
                    "swapCost": 0,
                    "insuranceAndService":
                        widget.swapRequest.extendDaysTotalCommission,
                    "extendId": widget.swapRequest.swapExtendTime!.last.id,
                    "kind": PaymentType.extendTime,
                  }).then((value) {
                    context
                        .read<SwapLiveBloc>()
                        .add(GetSwapLiveEvent(controller.getUserId));
                  });
                }
              },
              title:
                  '${locale!.pay} ${locale!.currency} ${addSpaces(widget.swapRequest.extendDaysTotalCommission)}',
              width: double.infinity,
              height: StyleConsts.buttonHeight,
              color: AppColors.greenColor,
              margin: const EdgeInsetsDirectional.only(
                bottom: StyleConsts.padding,
                start: StyleConsts.mediumMargin,
                end: StyleConsts.mediumMargin,
              ),
            );
          } else {
            return const Offstage();
          }
        }
      } else {
        return const Offstage();
      }
    } else {
      return const Offstage();
    }
  }
}
