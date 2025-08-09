import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/enums/swap_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../swap/presentation/bloc/swap_operation_bloc.dart';
import '../../../swap/presentation/widgets/swap_requests/swap_request_widget.dart';
import '../../../swap_detail/presentation/bloc/location_operation_bloc.dart';
import '../../../swap_detail/presentation/bloc/swap_bloc.dart';
import '../../../swap_detail/presentation/bloc/time_operation_bloc.dart';
import 'swap_request_review_page.dart';

class SwapRequestReviewPageView
    extends WidgetView<SwapRequestReviewPage, SwapRequestReviewPageController> {
  const SwapRequestReviewPageView(
    SwapRequestReviewPageController state, {
    Key? key,
  }) : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale.swapRequest,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale.swapRequest,
        leading: CustomBackButton(context),
      ),
      body: BlocListener<SwapOperationBloc, SwapOperationState>(
        listener: state.swapOperationStateHandler,
        child: BlocListener<TimeOperationBloc, TimeOperationState>(
          listener: state.timeOperationStateHandler,
          child: BlocListener<LocationOperationBloc, LocationOperationState>(
            listener: state.localetionOperationStateHandler,
            child: Column(
              children: [
                Expanded(
                  child: BlocBuilder<SwapBloc, SwapState>(
                    builder: (context, liveState) {
                      if (liveState is SwapLoading) {
                        return const CustomLoadingWidget(pop: true);
                      } else if (liveState is SwapLoaded) {
                        final request = liveState.swap;
                        if ((request.status == SwapStatus.newSwap.index) ||
                            (request.swapExtendTime != null &&
                                request.swapExtendTime!.isNotEmpty &&
                                request.swapExtendTime!.last.status == 0) ||
                            (request.swapLocationRes != null &&
                                request.swapLocationRes!.isNotEmpty &&
                                request.swapLocationRes!.last.status == 0)) {
                          return ListView(
                            children: [
                              Padding(
                                padding: const EdgeInsetsDirectional.only(
                                  top: StyleConsts.margin,
                                  bottom: StyleConsts.padding,
                                ),
                                child: SwapRequestWidget(
                                  controller: controller,
                                  request: request,
                                ),
                              ),
                            ],
                          );
                        } else {
                          return CustomErrorWidget(
                            title: AppLocalizations.of(context)!
                                .requestNotAvailable,
                            message: AppLocalizations.of(context)!
                                .youHaveAlreadyReviewedThisRequest,
                            hasImage: false,
                            firstButtonTitle: state.locale.back,
                            firstOnTap: () => Navigator.maybePop(context),
                          );
                        }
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
      ),
    );
  }
}
