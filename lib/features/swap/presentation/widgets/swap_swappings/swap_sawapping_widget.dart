import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../../core/util/app_util.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../nav_manager/presentation/cubit/nav_manager_cubit.dart';
import '../../../../profile/presentation/pages/swapped_cars_page.dart';
import '../../../../swap_detail/presentation/bloc/take_operation_bloc.dart';
import '../../../../swap_detail/presentation/bloc/time_operation_bloc.dart';
import '../../../../swap_detail/presentation/widgets/rating_bottom_sheet.dart';
import '../../bloc/swap_live_bloc.dart';
import 'swap_swapping_widget.ui.dart';

class SwapSwappingWidget extends StatefulWidget {
  const SwapSwappingWidget({Key? key}) : super(key: key);

  @override
  State<SwapSwappingWidget> createState() => SwapSwappingWidgetController();
}

class SwapSwappingWidgetController extends State<SwapSwappingWidget>
    with AutomaticKeepAliveClientMixin {
  AppLocalizations? locale;
  late GetStorageController controller;
  late SwapLiveBloc swapLiveBloc;
  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    controller = Get.put(GetStorageController());
    scrollController = ScrollController();

    Future.delayed(Duration.zero, () {
      swapLiveBloc.add(GetSwapLiveEvent(controller.getUserId));
    });

    scrollController.addListener(_onScroll);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    swapLiveBloc = BlocProvider.of<SwapLiveBloc>(
      context,
      listen: false,
    );
    locale = AppLocalizations.of(context);

    return SwapSwappingWidgetView(this);
  }

  void takeOperationHandler(BuildContext context, TakeOperationState tState) {
    if (tState is TakeOperationError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(context, tState.failure);
    }

    if (tState is TakeLoaded) {
      AppUtil.popLoading(context);
      AppUtil.showToast(
        locale!.swapStartedSuccessfuly,
      );
      swapLiveBloc.add(GetSwapLiveEvent(controller.getUserId));
    }

    if (tState is TakeBackLoaded) {
      AppUtil.popLoading(context);
      AppUtil.showToast(locale!.thankYouForYourSwap);
      swapLiveBloc.add(GetSwapLiveEvent(controller.getUserId));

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
      AppUtil.showToast(locale!.swapExtendTimeRequestSent);
      swapLiveBloc.add(GetSwapLiveEvent(controller.getUserId));
    }
  }

  void onRefresh() {
    swapLiveBloc.add(GetSwapLiveEvent(controller.getUserId));
  }

  Future<void> onAsyncRefresh() async {
    swapLiveBloc.add(GetSwapLiveEvent(controller.getUserId));
  }

  Future<void> onErrorRefresh() async {
    swapLiveBloc.add(GetSwapLiveEvent(controller.getUserId));
  }

  void goToHomePage() {
    context.read<NavManagerCubit>().changePage(0);
  }

  void goToSwappedCarsPage() {
    Navigator.of(context).pushNamed(SwappedCarsPage.routeName);
  }

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController) && swapLiveBloc.hasMore) {
      swapLiveBloc.add(GetNextSwapLiveEvent(controller.getUserId));
    }
  }

  @override
  bool get wantKeepAlive => true;
}
