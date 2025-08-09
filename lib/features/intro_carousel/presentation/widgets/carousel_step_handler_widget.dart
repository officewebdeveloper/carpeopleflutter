import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:card_swiper/card_swiper.dart';

import 'intro_carousel_step_1.dart';
import 'intro_carousel_step_2.dart';
import 'intro_carousel_step_3.dart';

class CarouselStepHandlerWidget extends StatelessWidget {
  const CarouselStepHandlerWidget({
    Key? key,
    required this.index,
    required this.swiperController,
    required this.carId,
    required this.isLoggedIn,
  }) : super(key: key);

  final int index;
  final SwiperController? swiperController;
  final String? carId;
  final bool? isLoggedIn;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    switch (index) {
      case 0:
        return IntroCarouselStep1(
          locale: locale,
          swiperController: swiperController,
        );
      case 1:
        return IntroCarouselStep2(
          locale: locale,
          swiperController: swiperController,
        );
      case 2:
        return IntroCarouselStep3(
          locale: locale,
          carId: carId,
          isLoggedIn: isLoggedIn,
        );
      default:
        return IntroCarouselStep1(
          locale: locale,
          swiperController: swiperController,
        );
    }
  }
}
