import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../../core/enums/confirmation_action.dart';
import '../../../../../core/enums/swap_change_sender.dart';
import '../../../../../core/util/app_util.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../new_car/presentation/widgets/user_info_bottom_sheet.dart';
import '../../../../swap_detail/presentation/bloc/time_operation_bloc.dart';
import '../../../domain/entities/swap_request.dart';
import 'swap_extend_time_request_card.ui.dart';

// ignore: must_be_immutable
class SwapExtendTimeRequestCard extends StatelessWidget {
  final SwapChangeSender scSender;
  final SwapRequest request;

  AppLocalizations? locale;

  SwapExtendTimeRequestCard({
    Key? key,
    required this.scSender,
    required this.request,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);

    return SwapExtendTimeRequestCarView(this);
  }

  bool isMe(SwapChangeSender scSender) {
    return scSender == SwapChangeSender.me;
  }

  void onCancelOrRefuseTap(BuildContext context) {
    try {
      if (request.swapExtendTime!.last.senderId == controller.getUserId) {
        AppUtil.showConfirmBottomSheet(
          context,
          confirmationAction: ConfirmationAction.confirm,
          title: locale!.cancelRequest,
          message: locale!.areYouSureYouWantToCancelThisRequest,
          yesTitle: locale!.cancelRequest,
          noTitle: locale!.back,
          yesAction: () {
            AppUtil.showLoading(context);
            BlocProvider.of<TimeOperationBloc>(
              context,
              listen: false,
            ).add(
              DeleteCancelExtendTimeEvent(
                request.swapExtendTime!.last.id,
              ),
            );
          },
          noAction: () {},
        );
      } else {
        AppUtil.showConfirmBottomSheet(
          context,
          confirmationAction: ConfirmationAction.confirm,
          title: locale!.refuse,
          message: locale!.areYouSureYouWantToRefuseThisRequest,
          yesTitle: locale!.refuse,
          noTitle: locale!.back,
          yesAction: () {
            AppUtil.showLoading(context);
            BlocProvider.of<TimeOperationBloc>(
              context,
              listen: false,
            ).add(
              PostConfirmExtendTimeEvent(
                false,
                request.swapExtendTime!.last.id,
                request.id,
                isMe(scSender)
                    ? request.receiverSwapAdReq!.user!.fullName
                    : request.senderSwapAdReq!.user!.fullName,
              ),
            );
          },
          noAction: () {},
        );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void onContactOrAcceptTap(BuildContext context) {
    try {
      if (request.swapExtendTime!.last.senderId == controller.getUserId) {
        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => UserInfoBottomSheet(
            isMe(scSender)
                ? request.receiverSwapAdReq!.user
                : request.senderSwapAdReq!.user,
          ),
        );
      } else {
        AppUtil.showLoading(context);
        BlocProvider.of<TimeOperationBloc>(
          context,
          listen: false,
        ).add(
          PostConfirmExtendTimeEvent(
            true,
            request.swapExtendTime!.last.id,
            request.id,
            isMe(scSender)
                ? request.receiverSwapAdReq!.user!.fullName
                : request.senderSwapAdReq!.user!.fullName,
          ),
        );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
