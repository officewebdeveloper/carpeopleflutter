import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/widget_view.dart';
import '../widgets/carousel_dot.dart';
import '../widgets/carousel_step_handler_widget.dart';
import 'intro_carousel_page.dart';

class IntroCarouselPageView
    extends WidgetView<IntroCarouselPage, IntroCarouselPageController> {
  const IntroCarouselPageView(IntroCarouselPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      cupertinoNavBar: null,
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                CarouselDot(state.introStep == 0),
                const SizedBox(width: 8),
                CarouselDot(state.introStep == 1),
                const SizedBox(width: 8),
                CarouselDot(state.introStep == 2),
              ],
            ),
            const SizedBox(height: 32),
            Expanded(
              child: Swiper(
                controller: state.swiperController,
                itemCount: 3,
                physics: const ClampingScrollPhysics(),
                curve: Curves.linear,
                duration: AppConsts.animationDefault,
                loop: false,
                onIndexChanged: state.onIndexChanged,
                viewportFraction: 1,
                itemBuilder: (context, index) => CarouselStepHandlerWidget(
                  index: index,
                  swiperController: state.swiperController,
                  carId: state.carId,
                  isLoggedIn: state.isLoggedIn,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
