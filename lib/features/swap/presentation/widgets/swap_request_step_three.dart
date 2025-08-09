import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../nav_manager/presentation/cubit/nav_manager_cubit.dart';
import '../../../nav_manager/presentation/pages/nav_manager.dart';
import '../../data/models/swap_request_step_model.dart';
import '../bloc/send_swap_request_bloc.dart';
import '../cubit/swap_req_step_cubit.dart';
import 'swap_request_step_three.ui.dart';

// ignore: must_be_immutable
class SwapRequestStepThree extends StatelessWidget {
  final SwapReqStepModel swapReqStepModel;

  AppLocalizations? locale;

  SwapRequestStepThree({
    Key? key,
    required this.swapReqStepModel,
  }) : super(key: key);

  late SendSwapRequestBloc swapRequestBloc;

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context)!;
    swapRequestBloc = BlocProvider.of<SendSwapRequestBloc>(
      context,
      listen: false,
    );

    return SwapRequestStepThreeView(this);
  }

  String _getDateFromDateTime(DateTime dateTime) {
    final month = dateTime.month < 10 ? '0${dateTime.month}' : dateTime.month;
    final day = dateTime.day < 10 ? '0${dateTime.day}' : dateTime.day;
    return '${dateTime.year}-$month-$day';
  }

  void onBackTap(BuildContext context) {
    context.read<SwapRequestStepCubit>().changeStep(SwapReqStepModel(
          step: 2,
          senderAd: swapReqStepModel.senderAd,
          receiverAd: swapReqStepModel.receiverAd,
          fromToDate: swapReqStepModel.fromToDate,
          calcSwap: swapReqStepModel.calcSwap,
        ));
  }

  void sendSwapRequestStateHandler(
    BuildContext context,
    SendSwapRequestState apiResult,
  ) {
    if (apiResult is SendSwapRequestError) {
      Navigator.of(context).pop();

      AppUtil.showFailureToast(context, apiResult.failure);
    }

    if (apiResult is SendSwapRequestLoaded) {
      try {
        Navigator.of(context).pop();

        Navigator.of(context).pushNamedAndRemoveUntil(
          NavManager.routeName,
          (Route<dynamic> route) => false,
        );
        context.read<NavManagerCubit>().changePage(2);
        AppUtil.showCompletedBottomSheet(
          context,
          title: locale!.swapRequest,
          detail: locale!.yourSwapRequestWasSentSuccessfuly,
        );
      } catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }
  }

  onSendRequestTap(BuildContext context) {
    try {
      AppUtil.showLoading(context);
      swapRequestBloc.add(
        PostSendSwapRequestEvent(
          controller.getUserId,
          {
            "senderSwapAdReq": swapReqStepModel.senderAd!.id,
            "receiverSwapAdReq": swapReqStepModel.receiverAd!.id,
            "fromToDate": {
              "from": _getDateFromDateTime(
                swapReqStepModel.fromToDate!.from!,
              ),
              "to": _getDateFromDateTime(
                swapReqStepModel.fromToDate!.to!,
              ),
            },
          },
        ),
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
