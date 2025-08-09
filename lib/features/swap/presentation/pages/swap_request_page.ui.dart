import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../data/models/swap_request_step_model.dart';
import '../cubit/swap_req_step_cubit.dart';
import '../widgets/swap_request_step.dart';
import 'swap_request_page.dart';

class SwapRequestPageView
    extends WidgetView<SwapRequestPage, SwapRequestPageController> {
  const SwapRequestPageView(SwapRequestPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SwapRequestStepCubit, SwapReqStepModel>(
      builder: (context, swapReq) {
        state.setPageTitle(swapReq);
        return AdaptiveScaffold(
          appBar: AndroidAppBar(
            title: state.title!,
            leading: CustomBackButton(context),
            hasDivider: false,
          ),
          cupertinoNavBar: IOSNavigationBar(
            title: state.title!,
            leading: CustomBackButton(context),
            hasDivider: false,
          ),
          body: SafeArea(
            child: SwapRequestStep(
              dateSelectType: state.dateSelectType,
              carAd: state.carAd,
              swapReq: swapReq,
              datesList: state.getDatesList(state.dateSelectType, state.dates),
            ),
          ),
        );
      },
    );
  }
}
