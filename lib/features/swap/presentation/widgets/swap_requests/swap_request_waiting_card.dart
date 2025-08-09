import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../../core/enums/confirmation_action.dart';
import '../../../../../core/util/app_util.dart';
import '../../../../new_car/presentation/widgets/user_info_bottom_sheet.dart';
import '../../../domain/entities/swap_request.dart';
import '../../bloc/swap_operation_bloc.dart';
import 'swap_request_waiting_card.ui.dart';

// ignore: must_be_immutable
class SwapRequestWaitingCard extends StatelessWidget {
  final SwapRequest? request;

  AppLocalizations? locale;

  SwapRequestWaitingCard({Key? key, this.request}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);

    return SwapRequestWaitingCardView(this);
  }

  void onCancelTap(BuildContext context) {
    try {
      AppUtil.showConfirmBottomSheet(
        context,
        confirmationAction: ConfirmationAction.confirm,
        title: locale!.cancelRequest,
        message: locale!.areYouSureYouWantToCancelThisRequest,
        yesTitle: locale!.cancelRequest,
        noTitle: locale!.back,
        yesAction: () {
          AppUtil.showLoading(context);
          BlocProvider.of<SwapOperationBloc>(context)
              .add(DeleteCancelSwapOperationEvent(
            request!.id,
            request!.receiverSwapAdReq!.user!.fullName,
          ));
        },
        noAction: () {},
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void onContactTap(BuildContext context) {
    try {
      showMaterialModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        builder: (context) => UserInfoBottomSheet(
          request!.receiverSwapAdReq!.user,
        ),
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
