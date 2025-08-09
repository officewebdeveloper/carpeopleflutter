import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../../core/util/app_util.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../nav_manager/presentation/cubit/nav_manager_cubit.dart';
import '../../../../swap_detail/presentation/bloc/location_operation_bloc.dart';
import '../../../../swap_detail/presentation/bloc/time_operation_bloc.dart';
import '../../bloc/get_swap_requests_bloc.dart';
import '../../bloc/swap_operation_bloc.dart';
import 'swap_requests_widget.ui.dart';

class SwapRequestsWidget extends StatefulWidget {
  final TabController? tabController;

  const SwapRequestsWidget({
    Key? key,
    required this.tabController,
  }) : super(key: key);

  @override
  State<SwapRequestsWidget> createState() => SwapRequestsWidgetController();
}

class SwapRequestsWidgetController extends State<SwapRequestsWidget>
    with AutomaticKeepAliveClientMixin {
  late GetSwapRequestsBloc swapRequestsBloc;
  GetStorageController? controller;
  late ScrollController scrollController;
  AppLocalizations? locale;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    swapRequestsBloc = BlocProvider.of<GetSwapRequestsBloc>(
      context,
      listen: false,
    );
    locale = AppLocalizations.of(context);

    return SwapRequestsWidgetView(this);
  }

  void goToHomePage() {
    context.read<NavManagerCubit>().changePage(0);
  }

  Future<void> onRefresh() async {
    swapRequestsBloc.add(
      GetGetSwapRequestsEvent(
        controller!.getUserId,
      ),
    );
  }

  void _initComponent() {
    controller = Get.put(GetStorageController());
    scrollController = ScrollController();
    Future.delayed(Duration.zero, () {
      swapRequestsBloc.add(
        GetGetSwapRequestsEvent(
          controller!.getUserId,
        ),
      );
    });

    scrollController.addListener(_onScroll);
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
          title: soState.isAccepted ? locale!.accepted : locale!.refused,
          detail: soState.isAccepted
              ? '${locale!.youAcceptedSwapRequestFrom} ${soState.userName}'
              : '${locale!.youRefusedSwapRequestFrom} ${soState.userName}',
          onTap: () {
            if (soState.isAccepted) {
              Navigator.of(context).maybePop();
              widget.tabController!.animateTo(1);
            } else {
              Navigator.of(context).maybePop();
            }
          },
        );

        swapRequestsBloc.add(
          GetGetSwapRequestsEvent(
            controller!.getUserId,
          ),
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
          title: locale!.cancelled,
          detail: '${locale!.youCancelledYouSwapRequestTo} ${soState.username}',
        );
        swapRequestsBloc.add(
          GetGetSwapRequestsEvent(
            controller!.getUserId,
          ),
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
          title: toState.isConfirmed ? locale!.accepted : locale!.refused,
          detail: toState.isConfirmed
              ? '${locale!.youAcceptedExtendTimeRequestFrom} ${toState.fullName}'
              : '${locale!.youRefusedExtendTimeRequestFrom} ${toState.fullName}',
          onTap: () {
            if (toState.isConfirmed) {
              Navigator.of(context).maybePop();
              widget.tabController!.animateTo(1);
            } else {
              Navigator.of(context).maybePop();
            }
          },
        );

        swapRequestsBloc.add(
          GetGetSwapRequestsEvent(
            controller!.getUserId,
          ),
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
          title: locale!.cancelled,
          detail: locale!.youCancelledYourExtendTimeRequest,
        );
        swapRequestsBloc.add(
          GetGetSwapRequestsEvent(
            controller!.getUserId,
          ),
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
          title: loState.isConfirmed ? locale!.accepted : locale!.refused,
          detail: loState.isConfirmed
              ? '${locale!.youAcceptedChangeLocationRequestFrom} ${loState.fullName}'
              : '${locale!.youRefusedChangeLocationRequestFrom} ${loState.fullName}',
          onTap: () {
            if (loState.isConfirmed) {
              Navigator.of(context).maybePop();
              widget.tabController!.animateTo(1);
            } else {
              Navigator.of(context).maybePop();
            }
          },
        );
        swapRequestsBloc.add(
          GetGetSwapRequestsEvent(
            controller!.getUserId,
          ),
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
          title: locale!.cancelled,
          detail: locale!.youCancelledYourChangeLocationRequest,
        );
        swapRequestsBloc.add(
          GetGetSwapRequestsEvent(
            controller!.getUserId,
          ),
        );
      } on Exception catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }
  }

  void onRetry() {
    swapRequestsBloc.add(
      GetGetSwapRequestsEvent(
        controller!.getUserId,
      ),
    );
  }

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController) &&
        swapRequestsBloc.hasMore) {
      swapRequestsBloc.add(
        GetNextSwapRequestsEvent(
          controller!.getUserId,
        ),
      );
    }
  }

  @override
  bool get wantKeepAlive => true;
}
