import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/swap_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/car_detail_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_bottom_sheet.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_row.dart';
import '../../../../core/widgets/from_to_date_widget.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../../swap_detail/domain/util/swap_util.dart';
import '../../../swap_detail/presentation/bloc/take_operation_bloc.dart';
import '../../../swap_detail/presentation/pages/swap_detail_page.dart';
import '../../../swap_detail/presentation/widgets/rating_bottom_sheet.dart';
import '../../../swap_detail/presentation/widgets/swap_cars_info.dart';
import '../../../swap_detail/presentation/widgets/swap_is_done_button.dart';
import '../../../swap_detail/presentation/widgets/swap_location_card.dart';
import '../../../swap_detail/presentation/widgets/swap_main_button.dart';
import '../../../swap_detail/presentation/widgets/swap_payment_button.dart';
import '../../../swap_detail/presentation/widgets/swap_payment_progress_bar.dart';
import '../../../swap_detail/presentation/widgets/swap_progress_bar.dart';
import 'time_calculating_widget.dart';

class SwapLiveInfoBottomSheet extends StatefulWidget {
  const SwapLiveInfoBottomSheet({
    Key? key,
    required this.swap,
    required this.onCloseTap,
  }) : super(key: key);

  final SwapRequest? swap;
  final VoidCallback onCloseTap;

  @override
  State<SwapLiveInfoBottomSheet> createState() =>
      _SwapLiveInfoBottomSheetState();
}

class _SwapLiveInfoBottomSheetState extends State<SwapLiveInfoBottomSheet> {
  AppLocalizations? locale;
  GetStorageController? getStorageController;
  bool isMe = false;

  @override
  void initState() {
    super.initState();
    getStorageController = Get.put(GetStorageController());
    if (widget.swap != null) {
      isMe = widget.swap!.senderSwapAdReq!.user!.id ==
          getStorageController!.getUserId;
    }
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);
    return BlocListener<TakeOperationBloc, TakeOperationState>(
      listener: takeOperationStateHandler,
      child: CustomBottomSheet(
        children: [
          CustomRow(
            horizontalMargin: const HorizontalMargin.symmetric(
              margin: StyleConsts.mediumMargin,
            ),
            child: Text(
              getPageTitle(),
              style: TextStyles.textTitleMediumBold,
            ),
          ),
          const CustomDivider(
            verticalMargin:
                VerticalMargin.symmetric(margin: StyleConsts.padding),
          ),
          CarsInfoWidget(request: widget.swap!, isMe: isMe),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
          TimeCalculatingWidget(swap: widget.swap!),
          if (widget.swap!.swapStatus.index < SwapStatus.senderTookCar.index ||
              userTurnToStartSwap)
            Column(
              children: [
                CustomRow(
                  horizontalMargin: const HorizontalMargin.symmetric(
                    margin: StyleConsts.mediumMargin,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        locale!.swapTime,
                        style: TextStyles.textMediumBold,
                      ),
                      const SizedBox(height: StyleConsts.textMargin),
                      Text(
                        CarDetailUtil.swapTimeString(
                          locale!,
                          widget.swap!.receiverSwapAdReq!.fromToTime!,
                        ),
                        style: TextStyles.textSmall.copyWith(
                          color: AppColors.textSubtitleColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const CustomDivider(
                  verticalMargin: VerticalMargin.symmetric(
                    margin: StyleConsts.padding,
                  ),
                ),
                SwapLocationRows(
                  request: widget.swap!,
                  showOnlyPickup: true,
                ),
                const CustomDivider(
                  verticalMargin: VerticalMargin.symmetric(
                    margin: StyleConsts.padding,
                  ),
                ),
              ],
            ),
          SwapProgressBar(
            title: [
              Text("${locale!.date} ", style: TextStyles.textSmall),
              if (widget.swap!.fromToDates!.isNotEmpty)
                if (SwapUtil.hasActiveExtendTimeRequest(widget.swap))
                  FromToDateWidget(
                    fromToDates: [
                      FromTo(
                        from: widget.swap!.fromToDates!.first.from,
                        id: "",
                        to: widget.swap!.swapExtendTime!.last.fromToDates!.to,
                      )
                    ],
                  )
                else
                  FromToDateWidget(
                    fromToDates: widget.swap!.fromToDates,
                  )
              else
                Text(
                  locale!.notAvailable,
                  style: TextStyles.textSmall
                      .copyWith(color: AppColors.textSubtitleColor),
                ),
            ],
            description: SwapUtil.getSwapDaysLeft(locale, widget.swap!),
            color: AppColors.accentColor,
            percent: SwapUtil.swapTimePercent(widget.swap),
          ),
          SwapPaymentProgressBar(
            request: widget.swap,
            locale: locale,
            isMe: isMe,
          ),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
          SwapPaymentButton(
            request: widget.swap,
            isMe: isMe,
            locale: locale,
            paymentFromBottomSheet: true,
            updateButtonStatus: (state) {},
          ),
          SwapMainButton(
            isMe: isMe,
            request: widget.swap,
            locale: locale,
            showExtendButton: false,
            updateButtonStatus: (state) {},
          ),
          SwapIsDoneButton(
            isMe: isMe,
            request: widget.swap,
            locale: locale,
            updateButtonStatus: (state) {},
          ),
          CustomRow(
            horizontalMargin: const HorizontalMargin.symmetric(
              margin: StyleConsts.mediumMargin,
            ),
            child: Row(
              children: [
                Expanded(
                  child: CustomButton(
                    onTap: widget.onCloseTap,
                    title: locale!.close,
                    width: double.infinity,
                    margin: const EdgeInsetsDirectional.only(
                      end: StyleConsts.margin,
                    ),
                    color: AppColors.lightButtonBG,
                    textColor: AppColors.textSubtitleColor,
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    onTap: () {
                      Navigator.of(context).pushNamed(
                        SwapDetailPage.routeName,
                        arguments: [
                          false,
                          widget.swap,
                        ],
                      );
                    },
                    title: locale!.swapDetail,
                    width: double.infinity,
                    margin: const EdgeInsetsDirectional.only(
                      start: StyleConsts.margin,
                    ),
                    color: AppColors.lightButtonBG,
                    textColor: AppColors.textSubtitleColor,
                  ),
                )
              ],
            ),
          ),
          const SizedBox(height: StyleConsts.padding),
        ],
      ),
    );
  }

  void takeOperationStateHandler(
    BuildContext context,
    TakeOperationState tState,
  ) {
    if (tState is TakeOperationError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, tState.failure);
    }

    if (tState is TakeLoaded) {
      AppUtil.popLoading(context);
      AppUtil.popLoading(context);
      Navigator.pushNamed(
        context,
        SwapDetailPage.routeName,
        arguments: [
          false,
          widget.swap,
        ],
      );
      AppUtil.showToast(locale!.swapStartedSuccessfuly);
    }

    if (tState is TakeBackLoaded) {
      try {
        AppUtil.popLoading(context);
        AppUtil.popLoading(context);
        AppUtil.showToast(locale!.thankYouForYourSwap);

        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => RatingBottomSheet(
            request: tState.swap,
            index: 0,
            isMe: SwapUtil.isMe(tState.swap!),
          ),
        ).then((value) {});
      } catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }
  }

  bool get userTurnToStartSwap =>
      (SwapUtil.isMe(widget.swap!) &&
          widget.swap!.swapStatus == SwapStatus.receiverTookCar) ||
      (!SwapUtil.isMe(widget.swap!) &&
          widget.swap!.swapStatus == SwapStatus.senderTookCar);

  String getPageTitle() {
    if (widget.swap!.swapStatus == SwapStatus.waitingForSwap ||
        userTurnToStartSwap) {
      if (TimeUtil.areDatesEqual(
          widget.swap!.fromToDates!.first.from!, DateTime.now())) {
        return locale!.youCanStartSwappingNow;
      } else if (SwapUtil.isBeforeSwapStart(widget.swap!)) {
        return "${locale!.yourSwapStartsIn} ${SwapUtil.getTimeRemainingTillSwap(locale!, widget.swap)}";
      } else {
        return locale!.yourSwap;
      }
    } else if (widget.swap!.swapStatus.index >
        SwapStatus.waitingForSwap.index) {
      return locale!.yourSwapLive;
    } else {
      return locale!.yourSwap;
    }
  }
}
