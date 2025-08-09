import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/util/app_util.dart';
import '../../../swap/presentation/bloc/swap_operation_bloc.dart';
import '../../../swap_detail/presentation/bloc/location_operation_bloc.dart';
import '../../../swap_detail/presentation/bloc/swap_bloc.dart';
import '../../../swap_detail/presentation/bloc/time_operation_bloc.dart';
import 'swap_request_review_page.ui.dart';

class SwapRequestReviewPage extends StatefulWidget {
  static const String routeName = '/swapRequestReview';
  const SwapRequestReviewPage({
    Key? key,
    required this.swapId,
  }) : super(key: key);

  final String swapId;

  @override
  State<SwapRequestReviewPage> createState() =>
      SwapRequestReviewPageController();
}

class SwapRequestReviewPageController extends State<SwapRequestReviewPage> {
  late AppLocalizations locale;
  late SwapBloc swapBloc;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context)!;
    return SwapRequestReviewPageView(this);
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

  swapOperationStateHandler(BuildContext context, SwapOperationState soState) {
    if (soState is SwapOperationError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, soState.failure);
    }

    if (soState is ConfirmSwapOperationLoaded) {
      try {
        AppUtil.popLoading(context);
        AppUtil.showCompletedBottomSheet(
          context,
          title: soState.isAccepted ? locale.accepted : locale.refused,
          detail: soState.isAccepted
              ? '${locale.youAcceptedSwapRequestFrom} ${soState.userName}'
              : '${locale.youRefusedSwapRequestFrom} ${soState.userName}',
          onTap: () {
            Navigator.maybePop(context);
            Navigator.maybePop(context);
          },
        );
      } catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }

    if (soState is CancelSwapOperationLoaded) {
      try {
        AppUtil.popLoading(context);
        AppUtil.showCompletedBottomSheet(
          context,
          title: locale.cancelled,
          detail: '${locale.youCancelledYouSwapRequestTo} ${soState.username}',
          onTap: () {
            Navigator.maybePop(context);
            Navigator.maybePop(context);
          },
        );
      } catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }
  }

  void timeOperationStateHandler(
    BuildContext context,
    TimeOperationState toState,
  ) {
    if (toState is TimeOperationError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, toState.failure);
    }

    if (toState is ConfirmExtendTimeLoaded) {
      try {
        AppUtil.popLoading(context);
        AppUtil.showCompletedBottomSheet(
          context,
          title: toState.isConfirmed ? locale.accepted : locale.refused,
          detail: toState.isConfirmed
              ? '${locale.youAcceptedExtendTimeRequestFrom} ${toState.fullName}'
              : '${locale.youRefusedExtendTimeRequestFrom} ${toState.fullName}',
          onTap: () {
            Navigator.maybePop(context);
            Navigator.maybePop(context);
          },
        );
      } catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }

    if (toState is CancelExtendTimeLoaded) {
      try {
        AppUtil.popLoading(context);
        AppUtil.showCompletedBottomSheet(
          context,
          title: locale.cancelled,
          detail: locale.youCancelledYourExtendTimeRequest,
          onTap: () {
            Navigator.maybePop(context);
            Navigator.maybePop(context);
          },
        );
      } catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }
  }

  void localetionOperationStateHandler(
      BuildContext context, LocationOperationState loState) {
    if (loState is LocationOperationError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, loState.failure);
    }

    if (loState is ConfirmChangeLocationLoaded) {
      try {
        AppUtil.popLoading(context);
        AppUtil.showCompletedBottomSheet(
          context,
          title: loState.isConfirmed ? locale.accepted : locale.refused,
          detail: loState.isConfirmed
              ? '${locale.youAcceptedChangeLocationRequestFrom} ${loState.fullName}'
              : '${locale.youRefusedChangeLocationRequestFrom} ${loState.fullName}',
          onTap: () {
            Navigator.maybePop(context);
            Navigator.maybePop(context);
          },
        );
      } on Exception catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }

    if (loState is CancelChangeLocationLoaded) {
      try {
        AppUtil.popLoading(context);
        AppUtil.showCompletedBottomSheet(
          context,
          title: locale.cancelled,
          detail: locale.youCancelledYourChangeLocationRequest,
          onTap: () {
            Navigator.maybePop(context);
            Navigator.maybePop(context);
          },
        );
      } on Exception catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }
  }

  void onRefresh() {
    swapBloc.add(GetSwapEvent(widget.swapId));
  }
}
