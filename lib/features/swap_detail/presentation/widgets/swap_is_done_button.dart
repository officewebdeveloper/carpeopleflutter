import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/swap_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/util/swap_util.dart';
import '../bloc/take_operation_bloc.dart';
import 'confirm_swap_rules_bottom_sheet.dart';

class SwapIsDoneButton extends StatelessWidget {
  const SwapIsDoneButton({
    Key? key,
    required SwapRequest? request,
    required bool isMe,
    required AppLocalizations? locale,
    required this.updateButtonStatus,
  })  : _request = request,
        _isMe = isMe,
        _locale = locale,
        super(key: key);

  final SwapRequest? _request;
  final bool _isMe;
  final AppLocalizations? _locale;
  final Function(bool status) updateButtonStatus;

  @override
  Widget build(BuildContext context) {
    if (SwapUtil.isSwapEnded(_request!) &&
        _request!.swapStatus != SwapStatus.complete) {
      if (_request!.swapStatus == SwapStatus.swapping) {
        return CustomButton(
            onTap: () => swappingIsDone(context),
            title: _locale!.swappingIsDone,
            width: double.infinity,
            height: StyleConsts.buttonHeight,
            margin: const EdgeInsetsDirectional.only(
              bottom: StyleConsts.padding,
              start: StyleConsts.mediumMargin,
              end: StyleConsts.mediumMargin,
            ),
            color: AppColors.greenColor);
      } else if ((_isMe &&
          _request!.swapStatus == SwapStatus.receiverTookCarBack)) {
        return CustomButton(
          onTap: () => swappingIsDoneSender(context),
          title: _locale!.swappingIsDone,
          width: double.infinity,
          height: StyleConsts.buttonHeight,
          margin: const EdgeInsetsDirectional.only(
            bottom: StyleConsts.padding,
            start: StyleConsts.mediumMargin,
            end: StyleConsts.mediumMargin,
          ),
          color: AppColors.greenColor,
        );
      } else if ((!_isMe &&
          _request!.swapStatus == SwapStatus.senderTookCarBack)) {
        return CustomButton(
          onTap: () => swappingIsDoneReceiver(context),
          title: _locale!.swappingIsDone,
          width: double.infinity,
          height: StyleConsts.buttonHeight,
          margin: const EdgeInsetsDirectional.only(
            bottom: StyleConsts.padding,
            start: StyleConsts.mediumMargin,
            end: StyleConsts.mediumMargin,
          ),
          color: AppColors.greenColor,
        );
      } else {
        updateButtonStatus(false);
        return const Offstage();
      }
    } else {
      updateButtonStatus(false);
      return const Offstage();
    }
  }

  void swappingIsDoneSender(BuildContext context) {
    try {
      showMaterialModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (_) => ConfirmSwapRulesBottomSheet(
          swap: _request!,
          onSubmit: () {
            Navigator.pop(context);
            AppUtil.showLoading(context);
            context.read<TakeOperationBloc>().add(PostTakeBackEvent(
                  _request!.id,
                  _request!.senderSwapAdReq!.user!.id,
                  _request,
                ));
          },
        ),
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void swappingIsDoneReceiver(BuildContext context) {
    try {
      showMaterialModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (_) => ConfirmSwapRulesBottomSheet(
          swap: _request!,
          onSubmit: () {
            Navigator.pop(context);
            AppUtil.showLoading(context);
            context.read<TakeOperationBloc>().add(PostTakeBackEvent(
                  _request!.id,
                  _request!.receiverSwapAdReq!.user!.id,
                  _request,
                ));
          },
        ),
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void swappingIsDone(BuildContext context) {
    try {
      showMaterialModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (_) => ConfirmSwapRulesBottomSheet(
          swap: _request!,
          onSubmit: () {
            Navigator.pop(context);
            if (_isMe) {
              AppUtil.showLoading(context);
              context.read<TakeOperationBloc>().add(PostTakeBackEvent(
                    _request!.id,
                    _request!.senderSwapAdReq!.user!.id,
                    _request,
                  ));
            } else {
              AppUtil.showLoading(context);
              context.read<TakeOperationBloc>().add(PostTakeBackEvent(
                    _request!.id,
                    _request!.receiverSwapAdReq!.user!.id,
                    _request,
                  ));
            }
          },
        ),
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
