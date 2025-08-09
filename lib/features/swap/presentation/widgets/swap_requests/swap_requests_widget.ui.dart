import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/app_constants/app_images.dart';
import '../../../../../core/styles/style_consts.dart';
import '../../../../../core/widgets/custom_error_widget.dart';
import '../../../../../core/widgets/custom_loading_widget.dart';
import '../../../../../core/widgets/custom_refreshable_list_builder.dart';
import '../../../../../core/widgets/http_error_widget.dart';
import '../../../../../core/widgets/pagination_loading.dart';
import '../../../../../core/widgets/refreshable_error_widget.dart';
import '../../../../../core/widgets/widget_view.dart';
import '../../../../swap_detail/presentation/bloc/location_operation_bloc.dart';
import '../../../../swap_detail/presentation/bloc/time_operation_bloc.dart';
import '../../bloc/get_swap_requests_bloc.dart';
import '../../bloc/swap_operation_bloc.dart';
import 'swap_request_widget.dart';
import 'swap_requests_widget.dart';

class SwapRequestsWidgetView
    extends WidgetView<SwapRequestsWidget, SwapRequestsWidgetController> {
  const SwapRequestsWidgetView(SwapRequestsWidgetController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<SwapOperationBloc, SwapOperationState>(
      listener: state.swapOperationStateHandler,
      child: BlocListener<TimeOperationBloc, TimeOperationState>(
        listener: state.timeOperationStateHandler,
        child: BlocListener<LocationOperationBloc, LocationOperationState>(
          listener: state.localetionOperationStateHandler,
          child: BlocBuilder<GetSwapRequestsBloc, GetSwapRequestsState>(
            builder: (context, requests) {
              if (requests is GetSwapRequestsLoading) {
                return const CustomLoadingWidget(pop: true);
              } else if (requests is GetSwapRequestsLoaded ||
                  requests is GetNextSwapRequestsLoading) {
                return state.swapRequestsBloc.swapRequests.isNotEmpty
                    ? CustomRefreshableListBuilder(
                        onRefresh: state.onRefresh,
                        controller: state.scrollController,
                        padding: const EdgeInsetsDirectional.only(
                          top: StyleConsts.margin,
                          bottom: StyleConsts.padding,
                        ),
                        itemCount: state.swapRequestsBloc.hasMore
                            ? state.swapRequestsBloc.swapRequests.length + 1
                            : state.swapRequestsBloc.swapRequests.length,
                        builder: (context, index) {
                          if (index >=
                              state.swapRequestsBloc.swapRequests.length) {
                            return const PaginationLoading();
                          } else {
                            return SwapRequestWidget(
                              controller: state.controller,
                              request:
                                  state.swapRequestsBloc.swapRequests[index],
                            );
                          }
                        },
                      )
                    : RefreshableErrorWidget(
                        errorWidget: CustomErrorWidget(
                          svgImage: AppImages.vectorNoRequestFound,
                          svgWidth: 220,
                          svgHeight: 142,
                          title: state.locale!.noRequestFound,
                          message: state.locale!.noRequestFoundDetail,
                          firstButtonTitle: state.locale!.checkCars,
                          firstOnTap: state.goToHomePage,
                        ),
                        onRefresh: state.onRefresh,
                      );
              } else if (requests is GetSwapRequestsError) {
                return HttpErrorWidget(
                  failure: requests.failure,
                  onRetry: state.onRetry,
                );
              } else {
                return const Offstage();
              }
            },
          ),
        ),
      ),
    );
  }
}
