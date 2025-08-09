import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../swap_detail/presentation/pages/swap_detail_page.dart';
import '../../../../swap_detail/presentation/widgets/rating_bottom_sheet.dart';
import '../../../domain/entities/swap_request.dart';
import '../../bloc/swap_live_bloc.dart';
import 'swap_request_progress_card.ui.dart';

// ignore: must_be_immutable
class SwapRequestInProgressCard extends StatefulWidget {
  final SwapRequest swapRequest;
  final bool isMe;

  const SwapRequestInProgressCard({
    Key? key,
    required this.swapRequest,
    required this.isMe,
  }) : super(key: key);

  @override
  State<SwapRequestInProgressCard> createState() =>
      SwapRequestInProgressCardController();
}

class SwapRequestInProgressCardController
    extends State<SwapRequestInProgressCard> {
  AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);

    return SwapRequestInProgressCardView(this);
  }

  void onRequestItemTap() {
    Navigator.of(context).pushNamed(
      SwapDetailPage.routeName,
      arguments: [
        false,
        widget.swapRequest,
      ],
    );
  }

  void _refresh(BuildContext context) {
    BlocProvider.of<SwapLiveBloc>(
      context,
      listen: false,
    ).add(GetSwapLiveEvent(widget.isMe
        ? widget.swapRequest.senderSwapAdReq!.id
        : widget.swapRequest.receiverSwapAdReq!.id));
  }

  void onRateSwapTap() {
    showMaterialModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) => RatingBottomSheet(
        request: widget.swapRequest,
        index: 0,
        isMe: widget.isMe,
      ),
    ).then((value) {
      _refresh(context);
    });
  }

  void onSwapDetailTap() {
    Navigator.of(context).pushNamed(
      SwapDetailPage.routeName,
      arguments: [
        false,
        widget.swapRequest,
      ],
    );
  }
}
