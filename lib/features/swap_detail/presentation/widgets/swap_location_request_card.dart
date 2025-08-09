import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/util/swap_util.dart';
import '../bloc/location_operation_bloc.dart';

class SwapLocationRequestCard extends StatelessWidget {
  const SwapLocationRequestCard({
    Key? key,
    required bool? isFromSwappedCars,
    required SwapRequest? request,
    required AppLocalizations? locale,
    required bool isMe,
  })  : _isFromSwappedCars = isFromSwappedCars,
        _request = request,
        _locale = locale,
        _isMe = isMe,
        super(key: key);

  final bool? _isFromSwappedCars;
  final SwapRequest? _request;
  final AppLocalizations? _locale;
  final bool _isMe;

  @override
  Widget build(BuildContext context) {
    if (!_isFromSwappedCars! &&
        SwapUtil.isSwapping(_request!) &&
        SwapUtil.hasPendingLocationRequest(_request)) {
      if (!SwapUtil.isSwapping(_request!)) {
        return const Offstage();
      } else {
        if (SwapUtil.hasPendingLocationRequest(_request)) {
          return Container(
            margin: const EdgeInsets.symmetric(
              horizontal: StyleConsts.margin,
            ),
            child: CustomCard(
              decoration: StyleConsts.universalDecoration,
              children: [
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    start: StyleConsts.mediumMargin,
                  ),
                  child: Text(
                    _locale!.locationChangeRequest,
                    style: TextStyles.textTitleMediumBold,
                  ),
                ),
                const CustomDivider(
                  verticalMargin: VerticalMargin.symmetric(
                    margin: StyleConsts.padding,
                  ),
                ),
                Container(
                  padding: const EdgeInsetsDirectional.only(
                    start: StyleConsts.mediumMargin,
                    end: StyleConsts.mediumMargin,
                  ),
                  child: Text(
                    SwapUtil.isLocationRequestSender(_request)
                        ? '${_locale!.yourRequestForLocationChangeWasSentTo} ${_request!.swapLocationRes!.last.senderUser!.id == _request!.senderSwapAdReq!.user!.id ? _request!.receiverSwapAdReq!.user!.fullName : _request!.senderSwapAdReq!.user!.fullName}. ${_locale!.waitingForAcceptanceNewLocationWillBe} "${_request!.swapLocationRes!.last.address!.address}"'
                        : '${_request!.swapLocationRes!.last.senderUser!.id == _request!.senderSwapAdReq!.user!.id ? _request!.senderSwapAdReq!.user!.fullName : _request!.receiverSwapAdReq!.user!.fullName} ${_locale!.requestedALocationChangeNewLocationWillBe} "${_request!.swapLocationRes!.last.address!.address}"',
                    style: TextStyles.textSmall
                        .copyWith(color: AppColors.textSubtitleColor),
                  ),
                ),
                const CustomDivider(
                  verticalMargin: VerticalMargin.symmetric(
                    margin: StyleConsts.padding,
                  ),
                ),
                if (SwapUtil.isLocationRequestSender(_request))
                  Align(
                    child: CustomButton(
                      onTap: () => cancelChangeLocation(context),
                      title: _locale!.cancelLocationChange,
                      width: double.infinity,
                      height: StyleConsts.buttonHeight,
                      margin: const EdgeInsetsDirectional.only(
                        start: StyleConsts.mediumMargin,
                        end: StyleConsts.mediumMargin,
                      ),
                      color: AppColors.lightButtonBG,
                      textColor: AppColors.textSubtitleColor,
                    ),
                  ),
                if (!SwapUtil.isLocationRequestSender(_request))
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: CustomButton(
                          onTap: () => refuseChangeLocation(context),
                          title: _locale!.refuse,
                          width: double.infinity,
                          height: StyleConsts.buttonHeight,
                          margin: const EdgeInsetsDirectional.only(
                            end: StyleConsts.margin,
                            start: StyleConsts.mediumMargin,
                          ),
                          color: AppColors.lightButtonBG,
                          textColor: AppColors.textSubtitleColor,
                        ),
                      ),
                      Expanded(
                        child: CustomButton(
                          onTap: () => acceptLocationChange(context),
                          title: _locale!.accept,
                          width: double.infinity,
                          height: StyleConsts.buttonHeight,
                          margin: const EdgeInsetsDirectional.only(
                            start: StyleConsts.margin,
                            end: StyleConsts.mediumMargin,
                          ),
                        ),
                      ),
                    ],
                  )
              ],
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

  void acceptLocationChange(BuildContext context) {
    try {
      AppUtil.showLoading(context);
      var userName = _isMe
          ? _request!.receiverSwapAdReq!.user!.fullName
          : _request!.senderSwapAdReq!.user!.fullName;

      context.read<LocationOperationBloc>().add(PostConfirmChangeLocationEvent(
            true,
            _request!.swapLocationRes!.last.id,
            userName,
          ));
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void refuseChangeLocation(BuildContext context) {
    try {
      AppUtil.showLoading(context);
      var userName = _isMe
          ? _request!.receiverSwapAdReq!.user!.fullName
          : _request!.senderSwapAdReq!.user!.fullName;
      context.read<LocationOperationBloc>().add(
            PostConfirmChangeLocationEvent(
              false,
              _request!.swapLocationRes!.last.id,
              userName,
            ),
          );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void cancelChangeLocation(BuildContext context) {
    try {
      AppUtil.showLoading(context);
      var userName = _isMe
          ? _request!.receiverSwapAdReq!.user!.fullName
          : _request!.senderSwapAdReq!.user!.fullName;
      context.read<LocationOperationBloc>().add(
            DeleteCancelChangeLocationEvent(
              _request!.swapLocationRes!.last.id,
              userName,
            ),
          );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
