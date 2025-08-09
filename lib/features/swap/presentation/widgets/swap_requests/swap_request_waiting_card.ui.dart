import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/colors/app_colors.dart';
import '../../../../../core/enums/swap_origin.dart';
import '../../../../../core/styles/style_consts.dart';
import '../../../../../core/styles/text_styles.dart';
import '../../../../../core/util/currency_format.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_card.dart';
import '../../../../../core/widgets/custom_divider.dart';
import '../../../../../core/widgets/from_to_date_widget.dart';
import '../../../../../core/widgets/view_on_map.dart';
import '../../../../../core/widgets/widget_view.dart';
import '../../../../map/data/models/custom_lat_lng.dart';
import '../../../domain/entities/swap_request.dart';
import '../both_cars_info.dart';
import '../main_car_image.dart';
import '../request_commission_row.dart';
import '../request_user_info_section.dart';
import 'swap_request_waiting_card.dart';

class SwapRequestWaitingCardView extends StatelessView<SwapRequestWaitingCard> {
  const SwapRequestWaitingCardView(SwapRequestWaitingCard widget, {Key? key})
      : super(widget, key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
        child: CustomCard(
          topMargin: 0,
          bottomMargin: StyleConsts.margin,
          bottomPadding: StyleConsts.mediumMargin,
          topPadding: StyleConsts.mediumMargin,
          width: double.infinity,
          decoration: StyleConsts.universalDecoration,
          children: [
            RequestUserInfoSection(
              request: widget.request,
              isMe: true,
              swapOrigin: SwapOrigin.swapRequest,
            ),
            MainCarImageWidget(
              isMe: true,
              request: widget.request,
            ),
            BothCarsInfo(
              isMe: true,
              request: widget.request,
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _AreaWidget(
              locale: widget.locale,
              request: widget.request,
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _PickupAndReturnLocation(
              locale: widget.locale,
              request: widget.request,
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _RequestDateRow(
              locale: widget.locale,
              request: widget.request,
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _DailyIncomeCostRow(
              request: widget.request,
              locale: widget.locale,
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            RequetCommissionRow(
              locale: widget.locale,
              request: widget.request,
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _ActionButtonsRow(
              onCancelTap: () => widget.onCancelTap(context),
              onContactTap: () => widget.onContactTap(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButtonsRow extends StatelessWidget {
  const _ActionButtonsRow({
    Key? key,
    required this.onCancelTap,
    required this.onContactTap,
  }) : super(key: key);

  final VoidCallback onCancelTap;
  final VoidCallback onContactTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      width: double.maxFinite,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Expanded(
            child: CustomButton(
              onTap: onCancelTap,
              title: locale.cancelRequest,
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
              onTap: onContactTap,
              title: locale.contact,
              width: double.infinity,
              margin:
                  const EdgeInsetsDirectional.only(start: StyleConsts.margin),
            ),
          )
        ],
      ),
    );
  }
}

class _DailyIncomeCostRow extends StatelessWidget {
  const _DailyIncomeCostRow({
    Key? key,
    required this.request,
    required AppLocalizations? locale,
  })  : _locale = locale,
        super(key: key);

  final SwapRequest? request;
  final AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  request!.perDaySenderIncome! > 0
                      ? _locale!.dailyIncome
                      : _locale!.dailyFee,
                  style: TextStyles.textMediumBold,
                ),
                const SizedBox(height: StyleConsts.textMargin),
                Text(
                  request!.perDaySenderIncome == 0
                      ? _locale!.free
                      : '${_locale!.currency} ${addSpaces(request!.perDaySenderIncome! >= 0 ? request!.perDaySenderIncome : request!.perDaySenderIncome!.abs())}',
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
                  request!.totalSenderIncome! > 0
                      ? _locale!.totalIncome
                      : _locale!.totalCost,
                  style: TextStyles.textMediumBold,
                ),
                const SizedBox(height: StyleConsts.textMargin),
                Text(
                  request!.totalSenderIncome == 0
                      ? _locale!.free
                      : '${_locale!.currency} ${addSpaces(request!.totalSenderIncome! >= 0 ? request!.totalSenderIncome : request!.totalSenderIncome!.abs())}',
                  style: TextStyles.textSmall.copyWith(
                    color: AppColors.textSubtitleColor,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _RequestDateRow extends StatelessWidget {
  const _RequestDateRow({
    Key? key,
    required AppLocalizations? locale,
    required this.request,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;
  final SwapRequest? request;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(start: StyleConsts.mediumMargin),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _locale!.requestDate,
                  style: TextStyles.textMediumBold,
                ),
                const SizedBox(height: StyleConsts.textMargin),
                if (request!.fromToDates!.isNotEmpty)
                  FromToDateWidget(
                    fromToDates: request!.fromToDates,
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
                  '${request!.swapDays} ${_locale!.day}',
                  style: TextStyles.textSmall.copyWith(
                    color: AppColors.textSubtitleColor,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _PickupAndReturnLocation extends StatelessWidget {
  const _PickupAndReturnLocation({
    Key? key,
    required AppLocalizations? locale,
    required this.request,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;
  final SwapRequest? request;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(
            horizontal: StyleConsts.mediumMargin,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                _locale!.pickupAndReturnLoc,
                style: TextStyles.textMediumBold,
              ),
              ViewOnMap(
                latLng: CustomLatLng(
                  request!.receiverSwapAdReq!.latitude as double?,
                  request!.receiverSwapAdReq!.longitude as double?,
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsetsDirectional.only(
            top: StyleConsts.textMargin,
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
    required AppLocalizations? locale,
    required this.request,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;
  final SwapRequest? request;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(
            horizontal: StyleConsts.mediumMargin,
          ),
          child: Text(
            _locale!.area,
            style: TextStyles.textMediumBold,
          ),
        ),
        Container(
          margin: const EdgeInsetsDirectional.only(
            top: StyleConsts.textMargin,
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
