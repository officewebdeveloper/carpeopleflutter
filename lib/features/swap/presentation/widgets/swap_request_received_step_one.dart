import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/enums/confirmation_action.dart';
import '../../../../core/util/app_util.dart';
import '../../domain/entities/swap_request.dart';
import '../bloc/swap_operation_bloc.dart';
import 'swap_request_received_step_one.ui.dart';

class SwapRequestReceivedStepOne extends StatefulWidget {
  final Function goToNextPage;
  final SwapRequest? request;

  const SwapRequestReceivedStepOne({
    Key? key,
    required this.goToNextPage,
    required this.request,
  }) : super(key: key);

  @override
  State<SwapRequestReceivedStepOne> createState() =>
      SwapRequestReceivedStepOneController();
}

class SwapRequestReceivedStepOneController
    extends State<SwapRequestReceivedStepOne> {
  AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context)!;
    return SwapRequestReceivedStepOneView(this);
  }

  void onNextTap() {
    widget.goToNextPage();
  }

  void onRefuseTap() {
    try {
      AppUtil.showConfirmBottomSheet(
        context,
        confirmationAction: ConfirmationAction.confirm,
        title: locale!.refuse,
        message: locale!.areYouSureYouWantToRefuseThisRequest,
        yesTitle: locale!.refuse,
        noTitle: locale!.back,
        yesAction: () {
          Navigator.of(context).pop();
          AppUtil.showLoading(context);
          BlocProvider.of<SwapOperationBloc>(context)
              .add(PostConfirmSwapOperationEvent(
            widget.request!.id,
            widget.request!.senderSwapAdReq!.user!.fullName,
            false,
          ));
        },
        noAction: () {},
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
