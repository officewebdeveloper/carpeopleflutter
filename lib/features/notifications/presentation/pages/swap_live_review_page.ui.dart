import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../swap/presentation/widgets/swap_swappings/swap_request_progress_card.dart';
import '../../../swap_detail/presentation/bloc/swap_bloc.dart';
import '../../../swap_detail/presentation/bloc/take_operation_bloc.dart';
import '../../../swap_detail/presentation/bloc/time_operation_bloc.dart';
import 'swap_live_review_page.dart';

class SwapLiveReviewPageView
    extends WidgetView<SwapLiveReviewPage, SwapLiveReviewPageController> {
  const SwapLiveReviewPageView(SwapLiveReviewPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale.swap,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale.swap,
        leading: CustomBackButton(context),
      ),
      body: BlocListener<TimeOperationBloc, TimeOperationState>(
        listener: state.timeOperationHandler,
        child: BlocListener<TakeOperationBloc, TakeOperationState>(
          listener: state.takeOperationHandler,
          child: Column(
            children: [
              Expanded(
                child: BlocBuilder<SwapBloc, SwapState>(
                  builder: (context, liveState) {
                    if (liveState is SwapLoading) {
                      return const CustomLoadingWidget(pop: true);
                    } else if (liveState is SwapLoaded) {
                      return ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              bottom: StyleConsts.padding,
                            ),
                            child: SwapRequestInProgressCard(
                              swapRequest: liveState.swap,
                              isMe: liveState.swap.senderSwapAdReq!.user!.id ==
                                  controller.getUserId,
                            ),
                          ),
                        ],
                      );
                    } else if (liveState is SwapError) {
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
            ],
          ),
        ),
      ),
    );
  }
}
