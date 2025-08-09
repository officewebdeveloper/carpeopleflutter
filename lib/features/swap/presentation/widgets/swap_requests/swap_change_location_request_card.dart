import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../../core/enums/confirmation_action.dart';
import '../../../../../core/enums/swap_change_sender.dart';
import '../../../../../core/util/app_util.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../new_car/presentation/widgets/user_info_bottom_sheet.dart';
import '../../../../swap_detail/presentation/bloc/location_operation_bloc.dart';
import '../../../domain/entities/swap_request.dart';
import 'swap_change_location_request_card.ui.dart';

// ignore: must_be_immutable
class SwapChangeLocationRequestCard extends StatelessWidget {
  final SwapChangeSender scSender;
  final SwapRequest request;

  AppLocalizations? locale;

  SwapChangeLocationRequestCard({
    Key? key,
    required this.scSender,
    required this.request,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);

    return SwapChangeLocationRequestCardView(this);
  }

  bool isMe(SwapChangeSender scSender) {
    return scSender == SwapChangeSender.me;
  }

  void onCancelOrRefuseTap(BuildContext context) {
    try {
      if (request.swapLocationRes!.last.senderUser!.id ==
          controller.getUserId) {
        AppUtil.showConfirmBottomSheet(
          context,
          confirmationAction: ConfirmationAction.confirm,
          title: locale!.cancelRequest,
          message: locale!.areYouSureYouWantToCancelThisRequest,
          yesTitle: locale!.cancelRequest,
          noTitle: locale!.back,
          yesAction: () {
            AppUtil.showLoading(context);
            BlocProvider.of<LocationOperationBloc>(context, listen: false)
                .add(DeleteCancelChangeLocationEvent(
              request.swapLocationRes!.last.id,
              isMe(scSender)
                  ? request.receiverSwapAdReq!.user!.fullName
                  : request.senderSwapAdReq!.user!.fullName,
            ));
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
            BlocProvider.of<LocationOperationBloc>(
              context,
              listen: false,
            ).add(
              PostConfirmChangeLocationEvent(
                false,
                request.swapLocationRes!.last.id,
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
      if (request.swapLocationRes!.last.senderUser!.id ==
          controller.getUserId) {
        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => UserInfoBottomSheet(isMe(scSender)
              ? request.receiverSwapAdReq!.user
              : request.senderSwapAdReq!.user),
        );
      } else {
        AppUtil.showLoading(context);
        BlocProvider.of<LocationOperationBloc>(
          context,
          listen: false,
        ).add(
          PostConfirmChangeLocationEvent(
            true,
            request.swapLocationRes!.last.id,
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
