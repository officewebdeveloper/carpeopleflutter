import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/colors/app_colors.dart';
import '../../../../../core/enums/swap_status.dart';
import '../../../../../core/styles/style_consts.dart';
import '../../../../../core/styles/text_styles.dart';
import '../../../../../core/util/car_detail_util.dart';
import '../../../../../core/widgets/custom_divider.dart';
import '../../../../../core/widgets/from_to_date_widget.dart';
import '../../../../../core/widgets/view_on_map.dart';
import '../../../../home/domain/entities/car_ad.dart';
import '../../../../map/data/models/custom_lat_lng.dart';
import '../../../../swap_detail/domain/util/swap_util.dart';
import 'swap_request_progress_card.dart';

class SwapLiveDetail extends StatelessWidget {
  const SwapLiveDetail({
    Key? key,
    required AppLocalizations? locale,
    required this.widget,
    required this.horizontalMargin,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;
  final SwapRequestInProgressCard widget;
  final double horizontalMargin;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: horizontalMargin),
          child: Text(
            _locale!.area,
            style: TextStyles.textMediumBold,
          ),
        ),
        Container(
          margin: EdgeInsetsDirectional.only(
            top: StyleConsts.textMargin,
            start: horizontalMargin,
            end: horizontalMargin,
          ),
          child: Text(
            widget.swapRequest.receiverSwapAdReq!.area != null
                ? widget.swapRequest.receiverSwapAdReq!.area!.content!
                : "N/A",
            style: TextStyles.textSmall
                .copyWith(color: AppColors.textSubtitleColor),
          ),
        ),
        const CustomDivider(
          verticalMargin: VerticalMargin.symmetric(
            margin: StyleConsts.padding,
          ),
        ),
        _SwapLocation(
          widget: widget,
          locale: _locale,
          horizontalMargin: horizontalMargin,
        ),
        Container(
          margin: EdgeInsetsDirectional.only(
            top: StyleConsts.textMargin,
            start: horizontalMargin,
            end: horizontalMargin,
          ),
          child: Text(
            widget.swapRequest.receiverSwapAdReq!.address!,
            style: TextStyles.textSmall
                .copyWith(color: AppColors.textSubtitleColor),
          ),
        ),
        const CustomDivider(
          verticalMargin: VerticalMargin.symmetric(
            margin: StyleConsts.padding,
          ),
        ),
        if (widget.swapRequest.swapStatus.index >= SwapStatus.swapping.index)
          Container(
            margin: EdgeInsets.symmetric(horizontal: horizontalMargin),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  _locale!.returnLocation,
                  style: TextStyles.textMediumBold,
                ),
                ViewOnMap(
                  latLng:
                      SwapUtil.hasAcceptedLocationRequest(widget.swapRequest)
                          ? CustomLatLng(
                              widget.swapRequest.swapLocationRes!.last.address!
                                  .latitude,
                              widget.swapRequest.swapLocationRes!.last.address!
                                  .longitude,
                            )
                          : CustomLatLng(
                              widget.swapRequest.receiverSwapAdReq!.latitude
                                  as double?,
                              widget.swapRequest.receiverSwapAdReq!.longitude
                                  as double?,
                            ),
                )
              ],
            ),
          ),
        if (widget.swapRequest.swapStatus.index >= SwapStatus.swapping.index)
          Container(
            margin: EdgeInsetsDirectional.only(
              top: StyleConsts.textMargin,
              start: horizontalMargin,
              end: horizontalMargin,
            ),
            child: Text(
              SwapUtil.hasAcceptedLocationRequest(widget.swapRequest)
                  ? widget.swapRequest.swapLocationRes!.last.address!.address!
                  : widget.swapRequest.receiverSwapAdReq!.address!,
              style: TextStyles.textSmall.copyWith(
                color: AppColors.textSubtitleColor,
              ),
            ),
          ),
        if (widget.swapRequest.swapStatus.index >= SwapStatus.swapping.index)
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
        Container(
          margin: EdgeInsetsDirectional.only(start: horizontalMargin),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      _locale!.swapStatus,
                      style: TextStyles.textMediumBold,
                    ),
                    const SizedBox(height: StyleConsts.textMargin),
                    Text(
                      widget.swapRequest.status!
                          .toInt()
                          .getSwapStatus()
                          .displayTitle(
                            _locale,
                            widget.isMe,
                            widget.swapRequest,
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
                      widget.swapRequest.status! < SwapStatus.swapping.index
                          ? _locale!.preferredPickupTime
                          : _locale!.preferredReturnTime,
                      style: TextStyles.textMediumBold,
                    ),
                    const SizedBox(height: StyleConsts.textMargin),
                    Text(
                      CarDetailUtil.swapTimeString(
                        _locale!,
                        widget.swapRequest.receiverSwapAdReq!.fromToTime ?? -1,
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
          verticalMargin: VerticalMargin.symmetric(
            margin: StyleConsts.padding,
          ),
        ),
        Container(
          margin: EdgeInsetsDirectional.only(start: horizontalMargin),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      widget.swapRequest.status! < SwapStatus.swapping.index
                          ? _locale!.requestDate
                          : _locale!.swapDates,
                      style: TextStyles.textMediumBold,
                    ),
                    const SizedBox(height: StyleConsts.textMargin),
                    if (widget.swapRequest.fromToDates!.isNotEmpty)
                      FromToDateWidget(
                        fromToDates: SwapUtil.hasActiveExtendTimeRequest(
                                widget.swapRequest)
                            ? [
                                FromTo(
                                  from: widget
                                      .swapRequest.fromToDates!.first.from,
                                  id: '',
                                  to: widget.swapRequest.swapExtendTime!.last
                                      .fromToDates!.to,
                                )
                              ]
                            : widget.swapRequest.fromToDates,
                      )
                    else
                      Text(
                        _locale!.notAvailable,
                        style: TextStyles.textSmall
                            .copyWith(color: AppColors.textSubtitleColor),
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
                      SwapUtil.hasActiveExtendTimeRequest(widget.swapRequest)
                          ? '${widget.swapRequest.totalDays} ${_locale!.day}'
                          : '${widget.swapRequest.swapDays} ${_locale!.day}',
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
          margin: EdgeInsetsDirectional.only(start: horizontalMargin),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      SwapUtil.swapDailyTitle(
                        _locale!,
                        widget.isMe,
                        widget.swapRequest,
                      ),
                      style: TextStyles.textMediumBold,
                    ),
                    const SizedBox(height: StyleConsts.textMargin),
                    Text(
                      SwapUtil.swapDailyValue(
                        _locale!,
                        widget.isMe,
                        widget.swapRequest,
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
                      SwapUtil.swapTotalAmountTitle(
                        _locale!,
                        widget.isMe,
                        widget.swapRequest,
                      ),
                      style: TextStyles.textMediumBold,
                    ),
                    const SizedBox(height: StyleConsts.textMargin),
                    Text(
                      SwapUtil.swapTotalAmountValue(
                        _locale!,
                        widget.isMe,
                        widget.swapRequest,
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
          verticalMargin: VerticalMargin.symmetric(
            margin: StyleConsts.padding,
          ),
        ),
        Container(
          margin: const EdgeInsetsDirectional.only(
            start: StyleConsts.mediumMargin,
            end: StyleConsts.mediumMargin,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                _locale!.swappyCommission,
                style: TextStyles.textMediumBold,
              ),
              const SizedBox(height: StyleConsts.textMargin),
              Text(
                SwapUtil.swapCommissionAmount(
                  _locale!,
                  widget.isMe,
                  widget.swapRequest,
                ),
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SwapLocation extends StatelessWidget {
  const _SwapLocation({
    Key? key,
    required this.widget,
    required AppLocalizations? locale,
    required this.horizontalMargin,
  })  : _locale = locale,
        super(key: key);

  final SwapRequestInProgressCard widget;
  final AppLocalizations? _locale;
  final double horizontalMargin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: horizontalMargin),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            widget.swapRequest.swapStatus.index >= SwapStatus.swapping.index
                ? _locale!.pickupLocaction
                : _locale!.pickupAndReturnLoc,
            style: TextStyles.textMediumBold,
          ),
          ViewOnMap(
            latLng: CustomLatLng(
              widget.swapRequest.receiverSwapAdReq!.latitude as double?,
              widget.swapRequest.receiverSwapAdReq!.longitude as double?,
            ),
          )
        ],
      ),
    );
  }
}
