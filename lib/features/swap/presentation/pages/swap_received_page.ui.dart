import 'package:flutter/material.dart';

import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../widgets/swap_request_received_step_one.dart';
import '../widgets/swap_request_received_step_two.dart';
import 'swap_received_page.dart';

class SwapReceivedPageView
    extends WidgetView<SwapReceivedPage, SwapReceivedPageController> {
  const SwapReceivedPageView(SwapReceivedPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.title!,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.title!,
        leading: CustomBackButton(context),
      ),
      body: SafeArea(
        child: state.step == 1
            ? SwapRequestReceivedStepOne(
                goToNextPage: state.goToNextPage,
                request: state.request,
              )
            : SwapRequestReceivedStepTwo(
                goBack: state.goBack,
                swapReq: state.request,
              ),
      ),
    );
  }
}
