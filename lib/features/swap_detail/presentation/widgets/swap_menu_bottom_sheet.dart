import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:swappy/core/enums/swap_status.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/location_picker_type.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../map/presentation/pages/pick_location_page.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/util/swap_util.dart';
import 'cancel_swap_bottom_sheet.dart';
import 'extend_time_date_picker_dialog.dart';

class SwapMenuBottomSheet extends StatelessWidget {
  final SwapRequest? swapRequest;
  final bool isMe;

  const SwapMenuBottomSheet({
    Key? key,
    required this.swapRequest,
    required this.isMe,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    final hasStartedSwapping =
        swapRequest!.status! >= SwapStatus.swapping.index;
    const circular = Radius.circular(StyleConsts.borderRadius);
    return WillPopScope(
      onWillPop: AppUtil.onBottomSheetBackPressed,
      child: SafeArea(
        top: false,
        child: Container(
          alignment: Alignment.bottomCenter,
          margin: const EdgeInsetsDirectional.only(
            bottom: StyleConsts.margin,
            start: StyleConsts.margin,
            end: StyleConsts.margin,
          ),
          width: double.infinity,
          color: Colors.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              CustomCard(
                width: double.infinity,
                bottomPadding: 0,
                topPadding: 0,
                bottomMargin: 0,
                children: [
                  if (SwapUtil.canSendExt(isMe, swapRequest!))
                    SizedBox(
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => onExtendTap(context),
                          borderRadius: BorderRadius.only(
                            topLeft: circular,
                            topRight: circular,
                            bottomLeft: (!SwapUtil.canSendLoc(swapRequest!) &&
                                    hasStartedSwapping)
                                ? circular
                                : Radius.zero,
                            bottomRight: (!SwapUtil.canSendLoc(swapRequest!) &&
                                    hasStartedSwapping)
                                ? circular
                                : Radius.zero,
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            margin: const EdgeInsetsDirectional.only(
                              top: StyleConsts.padding,
                              bottom: StyleConsts.padding,
                            ),
                            child: Text(
                              locale.extendTime,
                              style: TextStyles.textMedium,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (SwapUtil.canSendExt(isMe, swapRequest!) &&
                      (SwapUtil.canSendLoc(swapRequest!) ||
                          !hasStartedSwapping))
                    const CustomDivider(),
                  if (SwapUtil.canSendLoc(swapRequest!))
                    SizedBox(
                      width: double.maxFinite,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.only(
                            topLeft: !SwapUtil.canSendExt(isMe, swapRequest!)
                                ? circular
                                : Radius.zero,
                            topRight: !SwapUtil.canSendExt(isMe, swapRequest!)
                                ? circular
                                : Radius.zero,
                            bottomLeft:
                                hasStartedSwapping ? circular : Radius.zero,
                            bottomRight:
                                hasStartedSwapping ? circular : Radius.zero,
                          ),
                          onTap: () => onChangeReturnLocationTap(context),
                          child: Container(
                            alignment: Alignment.center,
                            margin: const EdgeInsetsDirectional.only(
                              top: StyleConsts.padding,
                              bottom: StyleConsts.padding,
                            ),
                            child: Text(
                              locale.changeReturnLocation,
                              style: TextStyles.textMedium,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (SwapUtil.canSendLoc(swapRequest!) && !hasStartedSwapping)
                    const CustomDivider(),
                  if (!hasStartedSwapping)
                    SizedBox(
                      width: double.maxFinite,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => onCancelSwapTap(context),
                          borderRadius: BorderRadius.only(
                            topLeft: !SwapUtil.canSendExt(isMe, swapRequest!) &&
                                    !SwapUtil.canSendLoc(swapRequest!)
                                ? circular
                                : Radius.zero,
                            topRight:
                                !SwapUtil.canSendExt(isMe, swapRequest!) &&
                                        !SwapUtil.canSendLoc(swapRequest!)
                                    ? circular
                                    : Radius.zero,
                            bottomLeft: circular,
                            bottomRight: circular,
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            margin: const EdgeInsetsDirectional.only(
                              top: StyleConsts.padding,
                              bottom: StyleConsts.padding,
                            ),
                            child: Text(
                              locale.cancelSwap,
                              style: TextStyles.textMedium
                                  .copyWith(color: AppColors.colorRed),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              Container(
                margin: const EdgeInsetsDirectional.only(
                  top: StyleConsts.margin,
                ),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(StyleConsts.borderRadius)),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius:
                        BorderRadius.circular(StyleConsts.borderRadius),
                    onTap: () => onCancelTap(context),
                    child: Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(StyleConsts.mediumMargin),
                      child: Text(
                        locale.cancel,
                        style: TextStyles.textMedium
                            .copyWith(color: AppColors.textSubtitleColor),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void onCancelTap(BuildContext context) {
    Navigator.of(context).pop();
  }

  void onCancelSwapTap(BuildContext context) {
    try {
      Navigator.of(context).pop();
      showMaterialModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        builder: (context) => const CancelSwapBottomSheet(),
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void onChangeReturnLocationTap(BuildContext context) {
    try {
      Navigator.pop(context);
      Navigator.of(context).pushNamed(
        PickLocationPage.routeName,
        arguments: {
          "locType": LocationPickerType.changePickupAndReturnLocation,
          "userId": isMe
              ? swapRequest!.senderSwapAdReq!.user!.id
              : swapRequest!.receiverSwapAdReq!.user!.id,
          "receiverUserId": !isMe
              ? swapRequest!.senderSwapAdReq!.user!.id
              : swapRequest!.receiverSwapAdReq!.user!.id,
          "swapId": swapRequest!.id,
        },
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void onExtendTap(BuildContext context) {
    try {
      AppUtil.popLoading(context);
      showMaterialModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        builder: (context) => ExtendTimeDatePickerBottomSheet(
          endDate: swapRequest!
              .fromToDates![swapRequest!.fromToDates!.length - 1].to,
          userId: isMe
              ? swapRequest!.senderSwapAdReq!.user!.id
              : swapRequest!.receiverSwapAdReq!.user!.id,
          swapId: swapRequest!.id,
          receiverUserId: isMe
              ? swapRequest!.receiverSwapAdReq!.user!.id
              : swapRequest!.senderSwapAdReq!.user!.id,
        ),
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
