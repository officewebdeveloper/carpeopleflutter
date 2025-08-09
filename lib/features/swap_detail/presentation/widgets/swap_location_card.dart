import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/location_picker_type.dart';
import '../../../../core/enums/swap_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/view_on_map.dart';
import '../../../map/data/models/custom_lat_lng.dart';
import '../../../map/presentation/pages/pick_location_page.dart';
import '../../../map/presentation/pages/view_location_page.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/util/swap_util.dart';
import '../bloc/swap_bloc.dart';

class SwapLocationCard extends StatelessWidget {
  const SwapLocationCard({
    Key? key,
    required AppLocalizations? locale,
    required SwapRequest? request,
    required bool? isFromSwappedCars,
    required bool isMe,
  })  : _locale = locale,
        _request = request,
        _isFromSwappedCars = isFromSwappedCars,
        _isMe = isMe,
        super(key: key);

  final AppLocalizations? _locale;
  final SwapRequest? _request;
  final bool? _isFromSwappedCars;
  final bool _isMe;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
      child: CustomCard(
        decoration: StyleConsts.universalDecoration,
        children: [
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
            ),
            child: Text(
              !SwapUtil.isSwapStarted(_request)
                  ? _locale!.swapDetail
                  : _locale!.swapLocation,
              textAlign: TextAlign.justify,
              style: TextStyles.textMediumBold,
            ),
          ),
          const CustomDivider(
            verticalMargin:
                VerticalMargin.symmetric(margin: StyleConsts.padding),
          ),
          if (!SwapUtil.isSwapStarted(_request))
            Column(
              children: [
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    start: StyleConsts.mediumMargin,
                    end: StyleConsts.mediumMargin,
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
                    _request!.receiverSwapAdReq!.area != null
                        ? _request!.receiverSwapAdReq!.area!.content!
                        : "N/A",
                    style: TextStyles.textSmall.copyWith(
                      color: AppColors.textSubtitleColor,
                    ),
                  ),
                ),
                const CustomDivider(
                  verticalMargin:
                      VerticalMargin.symmetric(margin: StyleConsts.padding),
                ),
              ],
            ),
          SwapLocationRows(request: _request!),
          if (SwapUtil.canSendLoc(_request!))
            const CustomDivider(
              verticalMargin:
                  VerticalMargin.symmetric(margin: StyleConsts.padding),
            ),
          if (!_isFromSwappedCars!)
            if (SwapUtil.canSendLoc(_request!))
              Align(
                child: CustomButton(
                  onTap: () => changeReturnLocation(context),
                  title: _locale!.changeReturnLocation,
                  width: double.infinity,
                  height: StyleConsts.buttonHeight,
                  margin: const EdgeInsets.symmetric(
                    horizontal: StyleConsts.mediumMargin,
                  ),
                  color: AppColors.lightButtonBG,
                  textColor: AppColors.textSubtitleColor,
                ),
              ),
        ],
      ),
    );
  }

  void changeReturnLocation(BuildContext context) {
    try {
      AppUtil.isConnectedToInternet().then((value) {
        if (!value) {
          AppUtil.showToast(
            _locale!.noInternetConnectionError,
          );
        } else {
          Navigator.of(context).pushNamed(
            PickLocationPage.routeName,
            arguments: {
              "locType": LocationPickerType.changePickupAndReturnLocation,
              "userId": _isMe
                  ? _request!.senderSwapAdReq!.user!.id
                  : _request!.receiverSwapAdReq!.user!.id,
              "receiverUserId": !_isMe
                  ? _request!.senderSwapAdReq!.user!.id
                  : _request!.receiverSwapAdReq!.user!.id,
              "swapId": _request!.id,
            },
          ).then((value) {
            BlocProvider.of<SwapBloc>(context).add(GetSwapEvent(_request!.id));
          });
        }
      });
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}

class SwapLocationRows extends StatelessWidget {
  const SwapLocationRows({
    Key? key,
    required SwapRequest request,
    this.showOnlyPickup = false,
  })  : _request = request,
        super(key: key);

  final SwapRequest _request;
  final bool showOnlyPickup;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsetsDirectional.only(
            start: StyleConsts.mediumMargin,
            end: StyleConsts.mediumMargin,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                showOnlyPickup
                    ? AppLocalizations.of(context)!.pickupLocaction
                    : _request.swapStatus.index >= SwapStatus.swapping.index
                        ? AppLocalizations.of(context)!.pickupLocaction
                        : AppLocalizations.of(context)!.pickupAndReturnLoc,
                style: TextStyles.textMediumBold,
              ),
              ViewOnMap(
                latLng: CustomLatLng(
                  _request.receiverSwapAdReq!.latitude as double?,
                  _request.receiverSwapAdReq!.longitude as double?,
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
            _request.receiverSwapAdReq!.address!,
            style: TextStyles.textSmall
                .copyWith(color: AppColors.textSubtitleColor),
          ),
        ),
        if (_request.swapStatus.index >= SwapStatus.swapping.index &&
            !showOnlyPickup)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      AppLocalizations.of(context)!.returnLocation,
                      style: TextStyles.textMediumBold,
                    ),
                    GestureDetector(
                      onTap: () => viewOnMapReturnLocation(context),
                      child: Text(
                        AppLocalizations.of(context)!.viewOnMap,
                        style: TextStyles.textButtonSmall.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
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
                  SwapUtil.hasAcceptedLocationRequest(_request)
                      ? _request.swapLocationRes!.last.address!.address!
                      : _request.receiverSwapAdReq!.address!,
                  style: TextStyles.textSmall.copyWith(
                    color: AppColors.textSubtitleColor,
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }

  void viewOnMapReturnLocation(BuildContext context) {
    try {
      AppUtil.isConnectedToInternet().then((value) {
        if (!value) {
          AppUtil.showToast(
            AppLocalizations.of(context)!.noInternetConnectionError,
          );
        } else {
          if (SwapUtil.hasAcceptedLocationRequest(_request)) {
            Navigator.of(context).pushNamed(
              ViewLocationPage.routeName,
              arguments: CustomLatLng(
                _request.swapLocationRes!.last.address!.latitude,
                _request.swapLocationRes!.last.address!.longitude,
              ),
            );
          } else {
            Navigator.of(context).pushNamed(
              ViewLocationPage.routeName,
              arguments: CustomLatLng(
                _request.receiverSwapAdReq!.latitude as double?,
                _request.receiverSwapAdReq!.longitude as double?,
              ),
            );
          }
        }
      });
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
