import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/car_detail_util.dart';
import '../../../../core/util/currency_format.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_footer.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/from_to_date_widget.dart';
import '../../../../core/widgets/view_on_map.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../car_detail/presentation/pages/car_detail_page.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../map/data/models/custom_lat_lng.dart';
import '../../../my_ads/data/models/tag_model.dart';
import '../../../my_ads/presentation/widgets/car_ad_tag_widget.dart';
import '../../domain/entities/swap_request.dart';
import 'request_commission_row.dart';
import 'swap_request_received_step_one.dart';

class SwapRequestReceivedStepOneView extends WidgetView<
    SwapRequestReceivedStepOne, SwapRequestReceivedStepOneController> {
  const SwapRequestReceivedStepOneView(
    SwapRequestReceivedStepOneController state, {
    Key? key,
  }) : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
                        bottomMargin: StyleConsts.mediumMargin,
                        width: double.infinity,
                        decoration: StyleConsts.universalDecoration,
                        children: [
                          _Title(locale: state.locale!),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          _BothCarsInfoRow(
                            request: widget.request,
                            locale: state.locale!,
                          ),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          _SwapTimeColumn(
                            request: widget.request,
                            locale: state.locale!,
                          ),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          _AreaWidget(
                            request: widget.request,
                            locale: state.locale!,
                          ),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          _PickupAndReturnLocationColumn(
                            request: widget.request,
                            locale: state.locale!,
                          ),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          _RequestDateRow(request: widget.request!),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          _DailyFeeRow(
                            request: widget.request,
                            locale: state.locale!,
                          ),
                          const CustomDivider(
                            verticalMargin: VerticalMargin.symmetric(
                              margin: StyleConsts.padding,
                            ),
                          ),
                          RequetCommissionRow(
                            locale: state.locale,
                            request: widget.request,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        CustomFooter(onTap: state.onNextTap, title: state.locale!.next),
      ],
    );
  }
}

class _DailyFeeRow extends StatelessWidget {
  const _DailyFeeRow({
    Key? key,
    required this.request,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwapRequest? request;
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
                request!.perDayReceiverIncome! > 0
                    ? _locale.dailyIncome
                    : _locale.dailyFee,
                style: TextStyles.textMediumBold,
              ),
              const SizedBox(height: StyleConsts.textMargin),
              Text(
                request!.perDayReceiverIncome == 0
                    ? _locale.free
                    : '${_locale.currency} ${addSpaces(request!.perDayReceiverIncome!.abs())}',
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
                request!.totalReceiverIncome! > 0
                    ? _locale.totalIncome
                    : _locale.totalCost,
                style: TextStyles.textMediumBold,
              ),
              const SizedBox(height: StyleConsts.textMargin),
              Text(
                request!.totalReceiverIncome == 0
                    ? _locale.free
                    : '${_locale.currency} ${addSpaces(request!.totalReceiverIncome! >= 0 ? request!.totalReceiverIncome : request!.totalReceiverIncome!.abs())}',
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: StyleConsts.mediumMargin),
      ],
    );
  }
}

class _RequestDateRow extends StatelessWidget {
  const _RequestDateRow({
    Key? key,
    required this.request,
  }) : super(key: key);

  final SwapRequest request;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Row(
      children: <Widget>[
        const SizedBox(width: StyleConsts.mediumMargin),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                locale.requestDate,
                style: TextStyles.textMediumBold,
              ),
              const SizedBox(height: StyleConsts.textMargin),
              if (request.fromToDates!.isNotEmpty)
                FromToDateWidget(
                  fromToDates: request.fromToDates,
                )
              else
                Text(
                  locale.notAvailable,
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
                locale.totalDays,
                style: TextStyles.textMediumBold,
              ),
              const SizedBox(height: StyleConsts.textMargin),
              Text(
                '${request.swapDays} ${locale.day}',
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 26),
      ],
    );
  }
}

class _BothCarsInfoRow extends StatelessWidget {
  const _BothCarsInfoRow({
    Key? key,
    required this.request,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwapRequest? request;
  final AppLocalizations _locale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 176,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          Column(
            children: <Widget>[
              Container(
                width: 124,
                height: 70,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                  child: CustomImage(
                    imageUrl: AppUtil.resizeCarImage(
                      context,
                      request!.receiverSwapAdReq!.adFiles!.first.imageUrl!,
                    ),
                    placeHolder: Image.asset(
                      AppImages.mainPlaceholder,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  width: 120,
                  margin: const EdgeInsetsDirectional.only(
                    top: StyleConsts.textMargin,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        _locale.yourCar,
                        style: TextStyles.textMediumBold,
                      ),
                      Text(
                        '${request!.receiverSwapAdReq!.car!.brandName} ${request!.receiverSwapAdReq!.car!.model}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        softWrap: true,
                        textAlign: TextAlign.center,
                        textWidthBasis: TextWidthBasis.parent,
                        style: TextStyles.textSmall.copyWith(fontSize: 10),
                      )
                    ],
                  ),
                ),
              ),
              Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.only(top: StyleConsts.margin),
                child: CustomButton(
                  onTap: () {
                    var tag = CarAdTagWidget(
                      title: AppUtil.getBadgeTitle(
                        _locale,
                        request!.receiverSwapAdReq!.status!,
                      ),
                      color: AppUtil.getAdStateColor(
                        request!.receiverSwapAdReq!.status!,
                      ),
                    );
                    CarAd carAd = request!.receiverSwapAdReq!;
                    final TagModel tagItem = TagModel(
                      tagTitle: tag,
                      infoTitle: _locale.swappy,
                      infoDetail: carAd.adminMessage,
                      showFooter: false,
                    );
                    Navigator.of(context).pushNamed(
                      CarDetailPage.routeName,
                      arguments: [
                        carAd,
                        tagItem,
                        null,
                      ],
                    );
                  },
                  title: _locale.seeFullDetail,
                  color: AppColors.greenColor,
                  width: 108,
                  height: 40,
                  margin: EdgeInsets.zero,
                  textStyle: TextStyles.textSmallBold.copyWith(
                    color: Colors.white,
                  ),
                ),
              )
            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.dividerColor,
              border: Border.all(color: AppColors.dividerColor),
            ),
            height: 172,
            width: 1,
          ),
          Column(
            children: <Widget>[
              Container(
                width: 124,
                height: 70,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                  child: CustomImage(
                    imageUrl: AppUtil.resizeCarImage(
                      context,
                      request!.senderSwapAdReq!.adFiles!.first.imageUrl!,
                    ),
                    placeHolder: Image.asset(
                      AppImages.mainPlaceholder,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  width: 120,
                  margin: const EdgeInsetsDirectional.only(
                    top: StyleConsts.textMargin,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        _locale.hostCar,
                        style: TextStyles.textMediumBold,
                      ),
                      Text(
                        '${request!.senderSwapAdReq!.car!.brandName} ${request!.senderSwapAdReq!.car!.model}',
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        softWrap: true,
                        textWidthBasis: TextWidthBasis.parent,
                        style: TextStyles.textSmall.copyWith(fontSize: 10),
                      )
                    ],
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: StyleConsts.margin),
                alignment: Alignment.center,
                child: CustomButton(
                  onTap: () {
                    // ignore: missing_required_param
                    CarAd? carAd = request!.senderSwapAdReq;
                    Navigator.of(context).pushNamed(
                      CarDetailPage.routeName,
                      arguments: [
                        carAd,
                        null,
                        true,
                      ],
                    );
                  },
                  title: _locale.seeFullDetail,
                  width: 108,
                  height: 40,
                  color: AppColors.greenColor,
                  margin: EdgeInsets.zero,
                  textStyle:
                      TextStyles.textSmallBold.copyWith(color: Colors.white),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}

class _PickupAndReturnLocationColumn extends StatelessWidget {
  const _PickupAndReturnLocationColumn({
    Key? key,
    required this.request,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwapRequest? request;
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
              children: [
                const SizedBox(width: StyleConsts.mediumMargin),
                Text(
                  _locale.pickupAndReturnLoc,
                  style: TextStyles.textMediumBold,
                ),
              ],
            ),
            Row(
              children: [
                ViewOnMap(
                  latLng: CustomLatLng(
                    request!.receiverSwapAdReq!.latitude as double?,
                    request!.receiverSwapAdReq!.longitude as double?,
                  ),
                ),
                const SizedBox(width: StyleConsts.mediumMargin),
              ],
            ),
          ],
        ),
        const SizedBox(height: StyleConsts.textMargin),
        Container(
          margin: const EdgeInsetsDirectional.only(
            start: StyleConsts.mediumMargin,
            end: StyleConsts.mediumMargin,
          ),
          child: Text(
            request!.receiverSwapAdReq!.address!,
            style: TextStyles.textSmall.copyWith(
              color: AppColors.textSubtitleColor,
            ),
          ),
        ),
      ],
    );
  }
}

class _AreaWidget extends StatelessWidget {
  const _AreaWidget({
    Key? key,
    required this.request,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwapRequest? request;
  final AppLocalizations _locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: [
            const SizedBox(width: StyleConsts.mediumMargin),
            Text(
              _locale.area,
              style: TextStyles.textMediumBold,
            ),
          ],
        ),
        const SizedBox(height: StyleConsts.textMargin),
        Container(
          margin: const EdgeInsetsDirectional.only(
            start: StyleConsts.mediumMargin,
            end: StyleConsts.mediumMargin,
          ),
          child: Text(
            request!.receiverSwapAdReq!.area != null
                ? request!.receiverSwapAdReq!.area!.content!
                : "N/A",
            style: TextStyles.textSmall.copyWith(
              color: AppColors.textSubtitleColor,
            ),
          ),
        ),
      ],
    );
  }
}

class _SwapTimeColumn extends StatelessWidget {
  const _SwapTimeColumn({
    Key? key,
    required this.request,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwapRequest? request;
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
        const SizedBox(height: StyleConsts.textMargin),
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Text(
              CarDetailUtil.swapTimeString(
                _locale,
                request!.receiverSwapAdReq!.fromToTime ?? -1,
              ),
              style: TextStyles.textSmall
                  .copyWith(color: AppColors.textSubtitleColor),
            ),
          ],
        )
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
        )
      ],
    );
  }
}
