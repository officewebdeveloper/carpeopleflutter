import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/enums/confirmation_action.dart';
import '../../../../../core/util/app_util.dart';
import '../../../domain/entities/swap_request.dart';
import '../../bloc/swap_operation_bloc.dart';
import '../../pages/swap_received_page.dart';
import 'swap_request_card.ui.dart';

// ignore: must_be_immutable
class SwapRequestCard extends StatelessWidget {
  final SwapRequest? request;

  AppLocalizations? locale;

  SwapRequestCard({
    Key? key,
    this.request,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);

    return SwapRequestCardView(this);
  }

  void onRefuseTap(BuildContext context) {
    try {
      AppUtil.showConfirmBottomSheet(
        context,
        confirmationAction: ConfirmationAction.confirm,
        title: locale!.refuse,
        message: locale!.areYouSureYouWantToRefuseThisRequest,
        yesTitle: locale!.refuse,
        noTitle: locale!.back,
        yesAction: () {
          AppUtil.showLoading(context);
          BlocProvider.of<SwapOperationBloc>(context)
              .add(PostConfirmSwapOperationEvent(
            request!.id,
            request!.senderSwapAdReq!.user!.fullName,
            false,
          ));
        },
        noAction: () {},
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void onInfoTap(BuildContext context) {
    Navigator.of(context).pushNamed(
      SwapReceivedPage.routeName,
      arguments: request,
    );
  }
}
