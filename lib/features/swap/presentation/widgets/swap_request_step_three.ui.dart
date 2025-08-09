import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:swappy/core/util/app_util.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/car_detail_util.dart';
import '../../../../core/util/currency_format.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/view_on_map.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../map/data/models/custom_lat_lng.dart';
import '../../../new_car/presentation/widgets/step_header_widget.dart';
import '../../data/models/swap_request_step_model.dart';
import '../bloc/send_swap_request_bloc.dart';
import 'swap_request_step_three.dart';

class SwapRequestStepThreeView extends StatelessView<SwapRequestStepThree> {
  const SwapRequestStepThreeView(SwapRequestStepThree widget, {Key? key})
      : super(widget, key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const StepHeaderWidget(
          step: 3,
          totalSteps: 3,
        ),
        Expanded(
          child: ListView(
            children: [
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: <Widget>[
                    Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: StyleConsts.margin,
                      ),
                      child: CustomCard(
                        topMargin: StyleConsts.margin,
                        bottomMargin: StyleConsts.mediumMargin,
                        bottomPadding: StyleConsts.mediumMargin,
                        width: double.infinity,
                        decoration: StyleConsts.universalDecoration,
                        children: [
                          // TITLE
                          _Title(locale: widget.locale!),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          // SECOND CAR INFO
                          _SecondCarInfo(
                            swapReqStepModel: widget.swapReqStepModel,
                            locale: widget.locale!,
                          ),
                          // FIRST CAR INFO
                          _FirstCarInfo(
                            swapReqStepModel: widget.swapReqStepModel,
                            locale: widget.locale!,
                          ),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          // REQUEST DATE INFO
                          _RequestDateRow(
                            swapReqStepModel: widget.swapReqStepModel,
                          ),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          // DAILY FEE INFO
                          _DailyFeeRow(
                            swapReqStepModel: widget.swapReqStepModel,
                            locale: widget.locale!,
                          ),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          // SWAP TIME INFO
                          _AreaAndComissionRow(
                            swapReqStepModel: widget.swapReqStepModel,
                            locale: widget.locale!,
                          ),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          _SwapPreferredTimeRow(
                            swapReqStepModel: widget.swapReqStepModel,
                            locale: widget.locale!,
                          ),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          // PICKUP AND RETURN LOCATION INFO
                          _PickupAndReturnLocation(
                            swapReqStepModel: widget.swapReqStepModel,
                            locale: widget.locale!,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CustomDivider(),
            Container(
              height: StyleConsts.footerHeight,
              width: double.maxFinite,
              decoration: StyleConsts.footerDecoration,
              child: Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.symmetric(
                  horizontal: StyleConsts.padding,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: CustomButton(
                        onTap: () => widget.onBackTap(context),
                        title: widget.locale!.back,
                        width: double.infinity,
                        height: StyleConsts.buttonHeight,
                        margin: const EdgeInsetsDirectional.only(
                          end: StyleConsts.margin,
                        ),
                        color: AppColors.lightButtonBG,
                        textColor: AppColors.textSubtitleColor,
                      ),
                    ),
                    Expanded(
                      child: BlocListener<SendSwapRequestBloc,
                          SendSwapRequestState>(
                        listener: widget.sendSwapRequestStateHandler,
                        child: CustomButton(
                          onTap: () => widget.onSendRequestTap(context),
                          title: widget.locale!.sendRequest,
                          width: double.infinity,
                          height: StyleConsts.buttonHeight,
                          margin: const EdgeInsetsDirectional.only(
                            start: StyleConsts.margin,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}

class _RequestDateRow extends StatelessWidget {
  const _RequestDateRow({
    Key? key,
    required this.swapReqStepModel,
  }) : super(key: key);

  final SwapReqStepModel swapReqStepModel;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Row(
      children: <Widget>[
        const SizedBox(width: StyleConsts.mediumMargin),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                locale!.requestDate,
                style: TextStyles.textMediumBold,
              ),
              const SizedBox(height: StyleConsts.textMargin),
              RichText(
                text: TextSpan(
                  text: TimeUtil.getFromDate(
                    locale,
                    swapReqStepModel.fromToDate!,
                  ),
                  style: TextStyles.textSmallBold,
                  children: [
                    TextSpan(
                      text: " ${locale.to} ",
                      style: TextStyles.textSmall.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                    ),
                    TextSpan(
                      text: TimeUtil.getToDate(
                        locale,
                        swapReqStepModel.fromToDate!,
                      ),
                      style: TextStyles.textSmallBold,
                    ),
                  ],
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
                locale.totalDays,
                style: TextStyles.textMediumBold,
              ),
              const SizedBox(height: StyleConsts.textMargin),
              Text(
                swapReqStepModel.calcSwap!.totalDays.toString(),
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: StyleConsts.mediumMargin)
      ],
    );
  }
}

class _Title extends StatelessWidget {
  const _Title({
    Key? key,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations _locale;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const SizedBox(width: StyleConsts.mediumMargin),
        Text(
          _locale.swapDetail,
          style: TextStyles.textTitleMediumBold,
        ),
      ],
    );
  }
}

class _FirstCarInfo extends StatelessWidget {
  const _FirstCarInfo({
    Key? key,
    required this.swapReqStepModel,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwapReqStepModel swapReqStepModel;
  final AppLocalizations _locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(top: StyleConsts.padding),
      child: Row(
        children: <Widget>[
          const SizedBox(width: StyleConsts.mediumMargin),
          Container(
            width: 82,
            height: 46,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
              child: CustomImage(
                imageUrl: AppUtil.resizeCarImage(
                  context,
                  swapReqStepModel.receiverAd!.adFiles!.first.imageUrl!,
                ),
                placeHolder: Image.asset(
                  AppImages.mainPlaceholder,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(width: StyleConsts.padding),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _locale.hostCar,
                  style: TextStyles.textMediumBold,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: StyleConsts.textMargin),
                Text(
                  '${swapReqStepModel.receiverAd!.car!.brandName} ${swapReqStepModel.receiverAd!.car!.model}',
                  maxLines: 2,
                  overflow: TextOverflow.fade,
                  softWrap: true,
                  textWidthBasis: TextWidthBasis.parent,
                  style: TextStyles.textSmall,
                )
              ],
            ),
          ),
          const SizedBox(width: StyleConsts.mediumMargin)
        ],
      ),
    );
  }
}

class _SecondCarInfo extends StatelessWidget {
  const _SecondCarInfo({
    Key? key,
    required this.swapReqStepModel,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwapReqStepModel swapReqStepModel;
  final AppLocalizations _locale;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const SizedBox(width: StyleConsts.mediumMargin),
        Container(
          width: 82,
          height: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
            child: CustomImage(
              imageUrl: AppUtil.resizeCarImage(
                context,
                swapReqStepModel.senderAd!.adFiles!.first.imageUrl!,
              ),
              placeHolder: Image.asset(
                AppImages.mainPlaceholder,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(width: StyleConsts.padding),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                _locale.myCar,
                style: TextStyles.textMediumBold,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: StyleConsts.textMargin),
              Text(
                '${swapReqStepModel.senderAd!.car!.brandName} ${swapReqStepModel.senderAd!.car!.model}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
                textWidthBasis: TextWidthBasis.parent,
                style: TextStyles.textSmall,
              )
            ],
          ),
        ),
        const SizedBox(width: StyleConsts.mediumMargin)
      ],
    );
  }
}

class _DailyFeeRow extends StatelessWidget {
  const _DailyFeeRow({
    Key? key,
    required this.swapReqStepModel,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwapReqStepModel swapReqStepModel;
  final AppLocalizations _locale;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const SizedBox(width: StyleConsts.mediumMargin),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                swapReqStepModel.calcSwap!.dailyFee! > 0
                    ? _locale.dailyIncome
                    : _locale.dailyCost,
                style: TextStyles.textMediumBold,
              ),
              const SizedBox(width: StyleConsts.textMargin),
              Text(
                swapReqStepModel.calcSwap!.dailyFee == 0
                    ? _locale.free
                    : '${_locale.currency} ${addSpaces(swapReqStepModel.calcSwap!.dailyFee! >= 0 ? swapReqStepModel.calcSwap!.dailyFee : swapReqStepModel.calcSwap!.dailyFee!.abs())}',
                style: TextStyles.textSmall.copyWith(
                  color: swapReqStepModel.calcSwap!.dailyFee == 0
                      ? AppColors.accentColor
                      : AppColors.textSubtitleColor,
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
                swapReqStepModel.calcSwap!.totalCost! > 0
                    ? _locale.totalIncome
                    : _locale.totalCost,
                style: TextStyles.textMediumBold,
              ),
              const SizedBox(height: StyleConsts.textMargin),
              Text(
                swapReqStepModel.calcSwap!.totalCost == 0
                    ? _locale.free
                    : '${_locale.currency} ${addSpaces(swapReqStepModel.calcSwap!.totalCost! > 0 ? swapReqStepModel.calcSwap!.totalCost : swapReqStepModel.calcSwap!.totalCost!.abs())}',
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: StyleConsts.mediumMargin)
      ],
    );
  }
}

class _AreaAndComissionRow extends StatelessWidget {
  const _AreaAndComissionRow({
    Key? key,
    required this.swapReqStepModel,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwapReqStepModel swapReqStepModel;
  final AppLocalizations _locale;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SizedBox(width: StyleConsts.mediumMargin),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                _locale.area,
                style: TextStyles.textMediumBold,
              ),
              const SizedBox(width: StyleConsts.textMargin),
              Text(
                swapReqStepModel.receiverAd!.area != null
                    ? swapReqStepModel.receiverAd!.area!.content!
                    : "N/A",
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
                _locale.swappyCommission,
                style: TextStyles.textMediumBold,
              ),
              const SizedBox(width: StyleConsts.textMargin),
              Text(
                swapReqStepModel.calcSwap!.commission == 0
                    ? _locale.free
                    : '${_locale.currency} ${addSpaces(swapReqStepModel.calcSwap!.commission)}',
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: StyleConsts.mediumMargin)
      ],
    );
  }
}

class _PickupAndReturnLocation extends StatelessWidget {
  const _PickupAndReturnLocation({
    Key? key,
    required this.swapReqStepModel,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwapReqStepModel swapReqStepModel;
  final AppLocalizations _locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              children: <Widget>[
                const SizedBox(width: StyleConsts.mediumMargin),
                Text(
                  _locale.pickupAndReturnLoc,
                  style: TextStyles.textMediumBold,
                ),
              ],
            ),
            Row(
              children: <Widget>[
                ViewOnMap(
                  latLng: CustomLatLng(
                    swapReqStepModel.receiverAd!.latitude as double?,
                    swapReqStepModel.receiverAd!.longitude as double?,
                  ),
                ),
                const SizedBox(width: StyleConsts.mediumMargin),
              ],
            )
          ],
        ),
        const SizedBox(height: StyleConsts.textMargin),
        Container(
          margin: const EdgeInsetsDirectional.only(
            start: StyleConsts.mediumMargin,
            end: StyleConsts.mediumMargin,
          ),
          child: Text(
            swapReqStepModel.receiverAd!.address!,
            style: TextStyles.textSmall.copyWith(
              color: AppColors.textSubtitleColor,
            ),
          ),
        ),
      ],
    );
  }
}

class _SwapPreferredTimeRow extends StatelessWidget {
  const _SwapPreferredTimeRow({
    Key? key,
    required this.swapReqStepModel,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwapReqStepModel swapReqStepModel;
  final AppLocalizations _locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Text(
              _locale.swapTime,
              style: TextStyles.textMediumBold,
            ),
          ],
        ),
        Container(
          margin: const EdgeInsetsDirectional.only(
            start: StyleConsts.mediumMargin,
            end: StyleConsts.mediumMargin,
          ),
          child: Text(
            CarDetailUtil.swapTimeString(
              _locale,
              swapReqStepModel.receiverAd!.fromToTime ?? -1,
            ),
            style: TextStyles.textSmall.copyWith(
              color: AppColors.textSubtitleColor,
            ),
          ),
        ),
      ],
    );
  }
}
