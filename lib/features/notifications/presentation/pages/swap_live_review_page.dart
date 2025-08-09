import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../swap_detail/presentation/bloc/swap_bloc.dart';
import '../../../swap_detail/presentation/bloc/take_operation_bloc.dart';
import '../../../swap_detail/presentation/bloc/time_operation_bloc.dart';
import '../../../swap_detail/presentation/widgets/rating_bottom_sheet.dart';
import 'swap_live_review_page.ui.dart';

class SwapLiveReviewPage extends StatefulWidget {
  static const String routeName = '/swapLiveReview';
  const SwapLiveReviewPage({
    Key? key,
    required this.swapId,
  }) : super(key: key);

  final String swapId;

  @override
  State<SwapLiveReviewPage> createState() => SwapLiveReviewPageController();
}

class SwapLiveReviewPageController extends State<SwapLiveReviewPage> {
  late final AppLocalizations locale;
  late SwapBloc swapBloc;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context)!;
    return SwapLiveReviewPageView(this);
  }

  void _initComponent() {
    Future.delayed(
      Duration.zero,
      () {
        swapBloc = BlocProvider.of<SwapBloc>(context, listen: false);

        swapBloc.add(GetSwapEvent(widget.swapId));
      },
    );
  }

  void takeOperationHandler(BuildContext context, TakeOperationState tState) {
    if (tState is TakeOperationError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, tState.failure);
    }

    if (tState is TakeLoaded) {
      AppUtil.popLoading(context);
      AppUtil.showToast(
        locale.swapStartedSuccessfuly,
      );
      swapBloc.add(GetSwapEvent(widget.swapId));
    }

    if (tState is TakeBackLoaded) {
      AppUtil.popLoading(context);
      AppUtil.showToast(locale.thankYouForYourSwap);
      swapBloc.add(GetSwapEvent(widget.swapId));

      showMaterialModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        builder: (context) => RatingBottomSheet(
          request: tState.swap,
          index: 0,
          isMe: tState.swap!.senderSwapAdReq!.user!.id == controller.getUserId,
        ),
      ).then((value) {});
    }
  }

  void timeOperationHandler(BuildContext context, TimeOperationState tState) {
    if (tState is TimeOperationError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, tState.failure);
    }

    if (tState is ExtendTimeLoaded) {
      AppUtil.popLoading(context);
      swapBloc.add(GetSwapEvent(widget.swapId));
    }
  }

  void onRefresh() {
    swapBloc.add(GetSwapEvent(widget.swapId));
  }
}
