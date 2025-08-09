import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/colors/app_colors.dart';
import '../../../../../core/enums/swap_origin.dart';
import '../../../../../core/styles/style_consts.dart';
import '../../../../../core/styles/text_styles.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_card.dart';
import '../../../../../core/widgets/custom_divider.dart';
import '../../../../../core/widgets/view_on_map.dart';
import '../../../../../core/widgets/widget_view.dart';
import '../../../../map/data/models/custom_lat_lng.dart';
import '../../../domain/entities/swap_request.dart';
import '../both_cars_info.dart';
import '../main_car_image.dart';
import '../request_user_info_section.dart';
import 'swap_change_location_request_card.dart';

class SwapChangeLocationRequestCardView
    extends StatelessView<SwapChangeLocationRequestCard> {
  const SwapChangeLocationRequestCardView(SwapChangeLocationRequestCard widget,
      {Key? key})
      : super(widget, key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
        child: CustomCard(
          topMargin: 0,
          bottomMargin: StyleConsts.margin,
          width: double.infinity,
          topPadding: StyleConsts.mediumMargin,
          bottomPadding: StyleConsts.mediumMargin,
          decoration: StyleConsts.universalDecoration,
          children: [
            RequestUserInfoSection(
              request: widget.request,
              isMe: widget.isMe(widget.scSender),
              swapOrigin: SwapOrigin.locationRequest,
            ),
            MainCarImageWidget(
              isMe: widget.isMe(widget.scSender),
              request: widget.request,
            ),
            BothCarsInfo(
              isMe: widget.isMe(widget.scSender),
              request: widget.request,
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _OldReturnLocation(request: widget.request),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _NewReturnLocation(
              locale: widget.locale,
              request: widget.request,
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _ActionButtonRows(
              request: widget.request,
              onCancelOrRefuseTap: () => widget.onCancelOrRefuseTap(context),
              onContactOrAcceptTap: () => widget.onContactOrAcceptTap(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButtonRows extends StatelessWidget {
  const _ActionButtonRows({
    Key? key,
    required this.request,
    required this.onCancelOrRefuseTap,
    required this.onContactOrAcceptTap,
  }) : super(key: key);

  final SwapRequest request;
  final VoidCallback onCancelOrRefuseTap;
  final VoidCallback onContactOrAcceptTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Expanded(
            child: CustomButton(
              onTap: onCancelOrRefuseTap,
              title: request.swapLocationRes!.last.senderUser!.id ==
                      controller.getUserId
                  ? locale!.cancelRequest
                  : locale!.refuse,
              width: double.infinity,
              margin: const EdgeInsetsDirectional.only(end: StyleConsts.margin),
              color: AppColors.lightButtonColor,
              textColor: AppColors.lightButtonTextColor,
            ),
          ),
          Expanded(
            child: CustomButton(
              onTap: onContactOrAcceptTap,
              title: request.swapLocationRes!.last.senderUser!.id ==
                      controller.getUserId
                  ? locale.contact
                  : locale.accept,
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

class _NewReturnLocation extends StatelessWidget {
  const _NewReturnLocation({
    Key? key,
    required AppLocalizations? locale,
    required this.request,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;
  final SwapRequest request;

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
                _locale!.newReturnLocation,
                style: TextStyles.textMediumBold,
              ),
              ViewOnMap(
                latLng: CustomLatLng(
                  request.swapLocationRes!.last.address!.latitude,
                  request.swapLocationRes!.last.address!.longitude,
                ),
              )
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
            request.swapLocationRes!.last.address!.address ?? '',
            style: TextStyles.textSmall.copyWith(
              color: AppColors.textSubtitleColor,
            ),
          ),
        ),
      ],
    );
  }
}

class _OldReturnLocation extends StatelessWidget {
  const _OldReturnLocation({
    Key? key,
    required this.request,
  }) : super(key: key);

  final SwapRequest request;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin:
              const EdgeInsets.symmetric(horizontal: StyleConsts.mediumMargin),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                locale.oldReturnLocation,
                style: TextStyles.textMediumBold,
              ),
              ViewOnMap(
                latLng: CustomLatLng(
                  request.receiverSwapAdReq!.latitude as double?,
                  request.receiverSwapAdReq!.longitude as double?,
                ),
              )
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
            request.receiverSwapAdReq!.address!,
            style: TextStyles.textSmall.copyWith(
              color: AppColors.textSubtitleColor,
            ),
          ),
        ),
      ],
    );
  }
}
