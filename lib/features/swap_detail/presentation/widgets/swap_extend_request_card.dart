import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/swap_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../bloc/time_operation_bloc.dart';

class SwapExtendRequestCard extends StatelessWidget {
  const SwapExtendRequestCard({
    Key? key,
    required SwapRequest? request,
    required AppLocalizations? locale,
    required GetStorageController? controller,
    required bool isMe,
  })  : _request = request,
        _locale = locale,
        _controller = controller,
        _isMe = isMe,
        super(key: key);

  final SwapRequest? _request;
  final AppLocalizations? _locale;
  final GetStorageController? _controller;
  final bool _isMe;

  @override
  Widget build(BuildContext context) {
    if (_request!.swapStatus == SwapStatus.swapping &&
        (_request!.swapExtendTime!.isNotEmpty &&
            _request!.swapExtendTime!.last.status == 0)) {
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
                _locale!.timeExtendRequest,
                textAlign: TextAlign.justify,
                style: TextStyles.textMediumBold.copyWith(fontSize: 16),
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
                _request!.swapExtendTime!.last.senderId ==
                        _controller!.getUserId
                    ? '${_locale!.timeExtendRequest} ${AppUtil.getDateString(_request!.swapExtendTime!.last.fromToDates!, _locale)} ${_locale!.wasSentTo} ${_request!.swapExtendTime!.last.senderId == _request!.senderSwapAdReq!.user!.id ? _request!.receiverSwapAdReq!.user!.fullName : _request!.senderSwapAdReq!.user!.fullName}. ${_locale!.waitingForAcceptance}'
                    : '${_request!.swapExtendTime!.last.senderId == _request!.senderSwapAdReq!.user!.id ? _request!.senderSwapAdReq!.user!.fullName : _request!.receiverSwapAdReq!.user!.fullName} ${_locale!.requestedForTimeExtend} ${AppUtil.getDateString(_request!.swapExtendTime!.last.fromToDates!, _locale)}',
                style: TextStyles.textMedium.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            if (_request!.swapExtendTime!.isNotEmpty &&
                _request!.swapExtendTime!.last.senderId ==
                    _controller!.getUserId)
              Align(
                child: CustomButton(
                  onTap: () => cancelExtendTime(context),
                  title: _locale!.cancelExtendTime,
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
            //if (state is SwapDetailChangedState)
            if (_request!.swapExtendTime!.isNotEmpty &&
                _request!.swapExtendTime!.last.senderId !=
                    _controller!.getUserId)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Expanded(
                    child: CustomButton(
                      onTap: () => refuseExtend(context),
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
                      onTap: () => acceptExtend(context),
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

  void acceptExtend(BuildContext context) {
    try {
      AppUtil.showLoading(context);
      context.read<TimeOperationBloc>().add(PostConfirmExtendTimeEvent(
          true,
          _request!.swapExtendTime!.last.id,
          _request!.id,
          _isMe
              ? _request!.receiverSwapAdReq!.user!.fullName
              : _request!.senderSwapAdReq!.user!.fullName));
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void refuseExtend(BuildContext context) {
    try {
      AppUtil.showLoading(context);
      context.read<TimeOperationBloc>().add(
            PostConfirmExtendTimeEvent(
              false,
              _request!.swapExtendTime!.last.id,
              _request!.id,
              _isMe
                  ? _request!.receiverSwapAdReq!.user!.fullName
                  : _request!.senderSwapAdReq!.user!.fullName,
            ),
          );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void cancelExtendTime(BuildContext context) {
    AppUtil.showLoading(context);
    context.read<TimeOperationBloc>().add(
          DeleteCancelExtendTimeEvent(
            _request!.swapExtendTime!.last.id,
          ),
        );
  }
}
