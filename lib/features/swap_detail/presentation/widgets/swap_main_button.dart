import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/enums/swap_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/util/swap_util.dart';
import '../bloc/take_operation_bloc.dart';
import 'extend_time_date_picker_dialog.dart';

class SwapMainButton extends StatelessWidget {
  const SwapMainButton({
    Key? key,
    required bool isMe,
    required SwapRequest? request,
    required AppLocalizations? locale,
    this.showExtendButton = true,
    required this.updateButtonStatus,
  })  : _isMe = isMe,
        _request = request,
        _locale = locale,
        super(key: key);

  final bool _isMe;
  final SwapRequest? _request;
  final AppLocalizations? _locale;
  final bool showExtendButton;
  final Function(bool status) updateButtonStatus;

  @override
  Widget build(BuildContext context) {
    if (_isMe &&
        _request!.swapStatus != SwapStatus.swapping &&
        (_request!.swapStatus == SwapStatus.waitingForSwap ||
            _request!.swapStatus == SwapStatus.receiverTookCar) &&
        SwapUtil.isSwapStartTime(_request, _isMe)) {
      return CustomButton(
        onTap: () => startSwappingSender(context),
        title: _locale!.startSwapping,
        width: double.infinity,
        height: StyleConsts.buttonHeight,
        margin: const EdgeInsetsDirectional.only(
          bottom: StyleConsts.padding,
          start: StyleConsts.mediumMargin,
          end: StyleConsts.mediumMargin,
        ),
      );
    } else if ((!_isMe &&
        _request!.swapStatus != SwapStatus.swapping &&
        (_request!.swapStatus == SwapStatus.waitingForSwap ||
            _request!.swapStatus == SwapStatus.senderTookCar) &&
        SwapUtil.isSwapStartTime(_request, _isMe))) {
      return CustomButton(
        onTap: () => startSwappingReceiver(context),
        title: _locale!.startSwapping,
        width: double.infinity,
        height: StyleConsts.buttonHeight,
        margin: const EdgeInsetsDirectional.only(
          bottom: StyleConsts.padding,
          start: StyleConsts.mediumMargin,
          end: StyleConsts.mediumMargin,
        ),
      );
    } else if (SwapUtil.canSendExt(_isMe, _request!) && showExtendButton) {
      return CustomButton(
        onTap: () => extendTime(context),
        title: _locale!.extendTime,
        width: double.infinity,
        margin: const EdgeInsetsDirectional.only(
          bottom: StyleConsts.padding,
          start: StyleConsts.mediumMargin,
          end: StyleConsts.mediumMargin,
        ),
      );
    } else {
      updateButtonStatus(false);
      return const Offstage();
    }
  }

  void extendTime(BuildContext context) {
    try {
      showMaterialModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        builder: (context) => ExtendTimeDatePickerBottomSheet(
          endDate: _request!.fromToDates![_request!.fromToDates!.length - 1].to,
          userId: _isMe
              ? _request!.senderSwapAdReq!.user!.id
              : _request!.receiverSwapAdReq!.user!.id,
          receiverUserId: !_isMe
              ? _request!.senderSwapAdReq!.user!.id
              : _request!.receiverSwapAdReq!.user!.id,
          swapId: _request!.id,
        ),
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void startSwappingReceiver(BuildContext context) {
    try {
      AppUtil.showLoading(context);
      context.read<TakeOperationBloc>().add(PostTakeEvent(
            context,
            _request!.id,
            _request!.receiverSwapAdReq!.user!.id,
          ));
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void startSwappingSender(BuildContext context) {
    try {
      AppUtil.showLoading(context);
      context.read<TakeOperationBloc>().add(PostTakeEvent(
            context,
            _request!.id,
            _request!.senderSwapAdReq!.user!.id,
          ));
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
