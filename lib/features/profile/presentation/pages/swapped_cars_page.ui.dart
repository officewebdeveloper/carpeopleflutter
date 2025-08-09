import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/custom_refreshable_list_builder.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/pagination_loading.dart';
import '../../../../core/widgets/refreshable_error_widget.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../nav_manager/presentation/cubit/nav_manager_cubit.dart';
import '../bloc/swap_history_bloc.dart';
import '../widgets/swapped_car_item.dart';
import 'swapped_cars_page.dart';

class SwappedCarsPageView
    extends WidgetView<SwappedCarsPage, SwappedCarsPageController> {
  const SwappedCarsPageView(SwappedCarsPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale!.swappedCars,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale!.swappedCars,
        leading: CustomBackButton(context),
      ),
      body: BlocBuilder<SwapHistoryBloc, SwapHistoryState>(
        builder: (context, shState) {
          if (shState is SwapHistoryLoading) {
            return const CustomLoadingWidget(pop: true);
          } else if (shState is SwapHistoryLoaded ||
              shState is SwapHistoryNextLoading) {
            return state.swapHistoryBloc.swapHistories.isNotEmpty
                ? CustomRefreshableListBuilder(
                    onRefresh: state.onRefresh,
                    controller: state.scrollController,
                    padding: const EdgeInsetsDirectional.only(
                      bottom: StyleConsts.margin,
                      top: StyleConsts.margin,
                    ),
                    itemCount: state.swapHistoryBloc.hasMore
                        ? state.swapHistoryBloc.swapHistories.length + 1
                        : state.swapHistoryBloc.swapHistories.length,
                    builder: (context, index) {
                      if (index >= state.swapHistoryBloc.swapHistories.length) {
                        return const PaginationLoading();
                      } else {
                        var swap = state.swapHistoryBloc.swapHistories[index];
                        if (swap.senderSwapAdReq!.user!.id ==
                            state.controller.getUserId) {
                          return SwappedCarItem(
                            swap: swap,
                            swapCarName:
                                '${swap.receiverSwapAdReq!.car!.brandName} ${swap.receiverSwapAdReq!.car!.model}',
                            yourCarName:
                                '${swap.senderSwapAdReq!.car!.brandName} ${swap.senderSwapAdReq!.car!.model}',
                            swapCarImage:
                                swap.receiverSwapAdReq!.adFiles!.first.imageUrl,
                            yourCarImage:
                                swap.senderSwapAdReq!.adFiles!.first.imageUrl,
                            isMe: swap.senderSwapAdReq!.user!.id ==
                                state.controller.getUserId,
                            userRates: state.swapHistoryBloc.comments,
                          );
                        } else {
                          return SwappedCarItem(
                            swap: swap,
                            swapCarName:
                                '${swap.senderSwapAdReq!.car!.brandName} ${swap.senderSwapAdReq!.car!.model}',
                            yourCarName:
                                '${swap.receiverSwapAdReq!.car!.brandName} ${swap.receiverSwapAdReq!.car!.model}',
                            swapCarImage:
                                swap.senderSwapAdReq!.adFiles!.first.imageUrl,
                            yourCarImage:
                                swap.receiverSwapAdReq!.adFiles!.first.imageUrl,
                            isMe: swap.senderSwapAdReq!.user!.id ==
                                state.controller.getUserId,
                            userRates: state.swapHistoryBloc.comments,
                          );
                        }
                      }
                    },
                  )
                : RefreshableErrorWidget(
                    errorWidget: Center(
                      child: CustomErrorWidget(
                        svgImage: AppImages.vectorNoRequestFound,
                        svgWidth: 220,
                        svgHeight: 140,
                        title: state.locale!.noSwappedCars,
                        message: state.locale!.noSwappedCarsDetail,
                        firstButtonTitle: state.locale!.findCars,
                        firstOnTap: () {
                          context.read<NavManagerCubit>().changePage(0);
                          Navigator.of(context).pop();
                        },
                      ),
                    ),
                    onRefresh: () async {
                      state.swapHistoryBloc.add(
                        GetSwapHistoryEvent(
                          state.controller.getUserId,
                        ),
                      );
                    },
                  );
          } else if (shState is SwapHistoryError) {
            return HttpErrorWidget(
              failure: shState.failure,
              onRetry: state.onRetry,
            );
          } else {
            return const Offstage();
          }
        },
      ),
    );
  }
}
