import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/util/get_storage_controller.dart';
import 'intro_carousel_page.ui.dart';

class IntroCarouselPage extends StatefulWidget {
  static const String routeName = '/intro';
  const IntroCarouselPage({Key? key}) : super(key: key);

  @override
  IntroCarouselPageController createState() => IntroCarouselPageController();
}

class IntroCarouselPageController extends State<IntroCarouselPage> {
  SwiperController? swiperController;
  AppLocalizations? locale;
  String? carId;
  bool? isLoggedIn;

  @override
  void initState() {
    super.initState();

    swiperController = SwiperController();
  }

  @override
  void dispose() {
    swiperController!.dispose();

    super.dispose();
  }

  int introStep = 0;
  @override
  Widget build(BuildContext context) {
    _initData(context);
    return IntroCarouselPageView(this);
  }

  void _initData(BuildContext context) {
    carId = ModalRoute.of(context)!.settings.arguments as String?;
    locale = AppLocalizations.of(context);
    final controller = Get.put(GetStorageController());
    isLoggedIn = controller.getIsLoggedIn;
  }

  void onIndexChanged(int index) {
    setState(() {
      introStep = index;
    });
  }
}
