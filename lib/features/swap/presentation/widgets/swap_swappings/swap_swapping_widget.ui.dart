import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/app_constants/app_images.dart';
import '../../../../../core/colors/app_colors.dart';
import '../../../../../core/widgets/custom_error_widget.dart';
import '../../../../../core/widgets/custom_loading_widget.dart';
import '../../../../../core/widgets/custom_refreshable_list_builder.dart';
import '../../../../../core/widgets/http_error_widget.dart';
import '../../../../../core/widgets/pagination_loading.dart';
import '../../../../../core/widgets/refreshable_error_widget.dart';
import '../../../../../core/widgets/widget_view.dart';
import '../../../../swap_detail/presentation/bloc/take_operation_bloc.dart';
import '../../../../swap_detail/presentation/bloc/time_operation_bloc.dart';
import '../../bloc/swap_live_bloc.dart';
import 'swap_request_progress_card.dart';
import 'swap_sawapping_widget.dart';

class SwapSwappingWidgetView
    extends WidgetView<SwapSwappingWidget, SwapSwappingWidgetController> {
  const SwapSwappingWidgetView(SwapSwappingWidgetController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<TimeOperationBloc, TimeOperationState>(
      listener: state.timeOperationHandler,
      child: BlocListener<TakeOperationBloc, TakeOperationState>(
        listener: state.takeOperationHandler,
        child: BlocBuilder<SwapLiveBloc, SwapLiveState>(
          builder: (context, liveState) {
            if (liveState is SwapLiveLoading) {
              return const CustomLoadingWidget(pop: true);
            } else if (liveState is SwapLiveLoaded ||
                liveState is SwapLiveNextLoading) {
              return state.swapLiveBloc.swapLive.isNotEmpty
                  ? CustomRefreshableListBuilder(
                      onRefresh: state.onAsyncRefresh,
                      controller: state.scrollController,
                      padding: const EdgeInsetsDirectional.only(bottom: 20),
                      itemCount: state.swapLiveBloc.hasMore
                          ? state.swapLiveBloc.swapLive.length + 1
                          : state.swapLiveBloc.swapLive.length,
                      builder: (context, index) {
                        if (index >= state.swapLiveBloc.swapLive.length) {
                          return const PaginationLoading();
                        } else {
                          return SwapRequestInProgressCard(
                            swapRequest: state.swapLiveBloc.swapLive[index],
                            isMe: state.swapLiveBloc.swapLive[index]
                                    .senderSwapAdReq!.user!.id ==
                                state.controller.getUserId,
                          );
                        }
                      },
                    )
                  : RefreshableErrorWidget(
                      errorWidget: CustomErrorWidget(
                        svgImage: AppImages.vectorNoRequestFound,
                        svgWidth: 220,
                        svgHeight: 142,
                        title: state.locale!.noSwappingFound,
                        message: state.locale!.noSwappingFoundDetail,
                        firstButtonTitle: state.locale!.showAds,
                        firstOnTap: state.goToHomePage,
                        secondButtonTitle: state.locale!.goToSwappedCars,
                        secondOnTap: state.goToSwappedCarsPage,
                        secondButtonColor: AppColors.greenColor,
                        secondButtonTextColor: Colors.white,
                      ),
                      onRefresh: state.onErrorRefresh,
                    );
            } else if (liveState is SwapLiveError) {
              return HttpErrorWidget(
                failure: liveState.failure,
                onRetry: state.onRefresh,
              );
            } else {
              return const Offstage();
            }
          },
        ),
      ),
    );
  }
}
