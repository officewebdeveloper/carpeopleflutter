import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../../swap/presentation/bloc/swap_live_bloc.dart';
import '../bloc/location_operation_bloc.dart';
import '../bloc/swap_bloc.dart';
import '../bloc/take_operation_bloc.dart';
import '../bloc/time_operation_bloc.dart';
import '../widgets/rating_bottom_sheet.dart';
import 'swap_detail_page.ui.dart';

class SwapDetailPage extends StatefulWidget {
  static const String routeName = '/swapDetail';

  const SwapDetailPage({Key? key}) : super(key: key);

  @override
  State<SwapDetailPage> createState() => SwapDetailPageController();
}

class SwapDetailPageController extends State<SwapDetailPage> {
  AppLocalizations? locale;

  SwapRequest? request;

  bool isThereMainButton = true;
  bool isTherePaymentButton = true;
  bool isThereDoneButton = true;
  bool isThereExtendPaymentButton = true;

  List<dynamic>? swapDetail;

  bool? isFromSwappedCars;

  bool isMe = false;

  GetStorageController? controller;

  SwapBloc? swapBloc;

  bool showRateButton = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(
      Duration.zero,
      () {
        swapBloc = BlocProvider.of<SwapBloc>(context);
        swapBloc!.add(GetSwapEvent(request!.id));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);

    return SwapDetailPageView(this);
  }

  void onRetry() {
    swapBloc!.add(GetSwapEvent(request!.id));
  }

  void handleSwapState(BuildContext context, SwapState swapState) {
    handleSwapReload(context, swapState);
  }

  Future<void> handleSwapReload(
    BuildContext context,
    SwapState swapState,
  ) async {
    if (swapState is SwapLoaded) {
      await Future.delayed(const Duration(milliseconds: 150));
      setState(() {
        request = swapState.swap;
      });
    }
  }

  Future<bool> onBackPressed() async {
    BlocProvider.of<SwapLiveBloc>(
      context,
      listen: false,
    ).add(GetSwapLiveEvent(controller!.getUserId));
    return true;
  }

  void _initData(BuildContext context) {
    swapDetail = ModalRoute.of(context)!.settings.arguments as List<dynamic>?;
    request = swapDetail?[1] as SwapRequest;
    isFromSwappedCars = swapDetail?[0] as bool;
    controller = Get.put(GetStorageController());
    isMe = request!.senderSwapAdReq!.user!.id == controller!.getUserId;
    locale = AppLocalizations.of(context);
  }

  updateDoneButtonStatus(status) {
    isThereDoneButton = status;
  }

  updateMainButtonStatus(status) {
    isThereMainButton = status;
  }

  updatePaymentButtonStatus(status) {
    isTherePaymentButton = status;
  }

  updateExtendPaymentButtonStatus(status) {
    isThereExtendPaymentButton = status;
  }

  void locationOperationStateHandler(
    BuildContext context,
    LocationOperationState locState,
  ) {
    if (locState is LocationOperationError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, locState.failure);
    }

    if (locState is ConfirmChangeLocationLoaded) {
      AppUtil.popLoading(context);
      swapBloc!.add(GetSwapEvent(request!.id));
    }

    if (locState is CancelChangeLocationLoaded) {
      AppUtil.popLoading(context);
      swapBloc!.add(GetSwapEvent(request!.id));
    }
  }

  void timeOperationStateHandler(
    BuildContext context,
    TimeOperationState tState,
  ) {
    if (tState is TimeOperationError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, tState.failure);
    }

    if (tState is ExtendTimeLoaded) {
      AppUtil.popLoading(context);
      AppUtil.showToast(locale!.swapExtendTimeRequestSent);
      swapBloc!.add(GetSwapEvent(request!.id));
    }

    if (tState is ConfirmExtendTimeLoaded) {
      AppUtil.popLoading(context);
      swapBloc!.add(GetSwapEvent(request!.id));
    }

    if (tState is CancelExtendTimeLoaded) {
      AppUtil.popLoading(context);
      swapBloc!.add(GetSwapEvent(request!.id));
    }
  }

  void takeOperationStateHandler(
    BuildContext context,
    TakeOperationState tState,
  ) {
    if (tState is TakeOperationError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, tState.failure);
    }

    if (tState is TakeLoaded) {
      AppUtil.popLoading(context);
      AppUtil.showToast(locale!.swapStartedSuccessfuly);
      swapBloc!.add(GetSwapEvent(request!.id));
    }

    if (tState is TakeBackLoaded) {
      try {
        AppUtil.popLoading(context);
        AppUtil.showToast(locale!.thankYouForYourSwap);
        swapBloc!.add(GetSwapEvent(request!.id));

        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => RatingBottomSheet(
            request: tState.swap,
            index: 0,
            isMe:
                tState.swap!.senderSwapAdReq!.user!.id == controller!.getUserId,
          ),
        ).then((value) {});
      } catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }
  }

  showRateButtonCallback(bool showButton) {
    setState(() {
      showRateButton = showButton;
    });
  }

  Future<void> onAsyncRefresh() async {
    swapBloc!.add(GetSwapEvent(request!.id));
  }
}
