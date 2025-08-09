import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/custom_refreshable_list.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../domain/util/swap_util.dart';
import '../bloc/location_operation_bloc.dart';
import '../bloc/swap_bloc.dart';
import '../bloc/take_operation_bloc.dart';
import '../bloc/time_operation_bloc.dart';
import '../widgets/swap_android_app_bar.dart';
import '../widgets/swap_car_condition_card.dart';
import '../widgets/swap_cars_info.dart';
import '../widgets/swap_contact_detail_button.dart';
import '../widgets/swap_extend_request_card.dart';
import '../widgets/swap_ios_navigation_bar.dart';
import '../widgets/swap_location_card.dart';
import '../widgets/swap_location_request_card.dart';
import '../widgets/swap_rating_widgets.dart';
import '../widgets/swap_timing_and_payment_card.dart';
import 'swap_detail_page.dart';

class SwapDetailPageView
    extends WidgetView<SwapDetailPage, SwapDetailPageController> {
  const SwapDetailPageView(SwapDetailPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: state.onBackPressed,
      child: AdaptiveScaffold(
        appBar: null,
        cupertinoNavBar: null,
        body: BlocListener<LocationOperationBloc, LocationOperationState>(
          listener: state.locationOperationStateHandler,
          child: BlocListener<TimeOperationBloc, TimeOperationState>(
            listener: state.timeOperationStateHandler,
            child: BlocListener<TakeOperationBloc, TakeOperationState>(
              listener: state.takeOperationStateHandler,
              child: SizedBox(
                width: double.infinity,
                child: BlocConsumer<SwapBloc, SwapState>(
                  listener: state.handleSwapState,
                  listenWhen: (oldState, newState) => newState is SwapLoaded,
                  builder: (context, swap) {
                    if (swap is SwapLoading) {
                      return Column(
                        children: [
                          kIsIOS
                              ? SwapIOSNavigationBar(
                                  locale: state.locale,
                                  request: state.request,
                                  isMe: state.isMe,
                                  parentContext: context,
                                )
                              : SwapAndroidAppBar(
                                  locale: state.locale,
                                  request: state.request,
                                  isMe: state.isMe,
                                  parentContext: context,
                                ),
                          const Expanded(
                            child: CustomLoadingWidget(pop: true),
                          )
                        ],
                      );
                    } else if (swap is SwapLoaded) {
                      return Column(
                        children: [
                          kIsIOS
                              ? SwapIOSNavigationBar(
                                  locale: state.locale,
                                  request: state.request,
                                  isMe: state.isMe,
                                  parentContext: context,
                                )
                              : SwapAndroidAppBar(
                                  locale: state.locale,
                                  request: state.request,
                                  isMe: state.isMe,
                                  parentContext: context,
                                ),
                          Expanded(
                            child: CustomRefreshableList(
                              onRefresh: state.onAsyncRefresh,
                              padding: EdgeInsets.zero,
                              children: <Widget>[
                                SwapCarsInfoWidget(
                                  locale: state.locale,
                                  request: state.request,
                                  isMe: state.isMe,
                                ),
                                SwapContactDetailButton(
                                  isMe: state.isMe,
                                  request: state.request,
                                  locale: state.locale,
                                  controller: state.controller,
                                ),
                                SwapCarConditionCard(
                                  isMe: state.isMe,
                                  request: state.request,
                                  locale: state.locale,
                                ),
                                SwapLocationCard(
                                  locale: state.locale,
                                  request: state.request,
                                  isFromSwappedCars: state.isFromSwappedCars,
                                  isMe: state.isMe,
                                ),
                                SwapLocationRequestCard(
                                  isFromSwappedCars: state.isFromSwappedCars,
                                  request: state.request,
                                  locale: state.locale,
                                  isMe: state.isMe,
                                ),
                                SwapTimingAndPaymentCard(
                                  isFromSwappedCars: state.isFromSwappedCars,
                                  locale: state.locale,
                                  request: state.request,
                                  isMe: state.isMe,
                                  isTherePaymentButton:
                                      state.isTherePaymentButton,
                                  isThereMainButton: state.isThereMainButton,
                                  isThereDoneButton: state.isThereDoneButton,
                                  isThereExtendPaymentButton:
                                      state.isThereExtendPaymentButton,
                                  updateDoneButtonStatus:
                                      state.updateDoneButtonStatus,
                                  updateExtendPaymentButtonStatus:
                                      state.updateExtendPaymentButtonStatus,
                                  updateMainButtonStatus:
                                      state.updateMainButtonStatus,
                                  updatePaymentButtonStatus:
                                      state.updatePaymentButtonStatus,
                                  showRateButton: state.showRateButton,
                                ),
                                if (!state.isFromSwappedCars! &&
                                    SwapUtil.hasSwapExtendRequest(
                                        state.request))
                                  SwapExtendRequestCard(
                                    request: state.request,
                                    locale: state.locale,
                                    controller: state.controller,
                                    isMe: state.isMe,
                                  ),
                                if (SwapUtil.showRatedCard(
                                    state.isMe, state.request))
                                  SwapRatingWidgets(
                                    isMe: state.isMe,
                                    request: state.request,
                                    locale: state.locale,
                                    showRateButton:
                                        state.showRateButtonCallback,
                                  ),
                                const SizedBox(height: 24),
                              ],
                            ),
                          ),
                        ],
                      );
                    } else if (swap is SwapError) {
                      return HttpErrorWidget(
                        failure: swap.failure,
                        onRetry: state.onRetry,
                      );
                    } else {
                      return const Offstage();
                    }
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
