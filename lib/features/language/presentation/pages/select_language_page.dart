import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swappy/core/cubit/locale_cubit.dart';

import '../../../../core/util/get_storage_controller.dart';
import '../../../intro_carousel/presentation/pages/intro_carousel_page.dart';
import 'select_language_page.ui.dart';

class SelectLanguagePage extends StatefulWidget {
  static const String routeName = '/selectLanguage';

  const SelectLanguagePage({Key? key}) : super(key: key);

  @override
  State<SelectLanguagePage> createState() => SelectLanguagePageController();
}

class SelectLanguagePageController extends State<SelectLanguagePage> {
  String? carId;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    carId = ModalRoute.of(context)!.settings.arguments as String?;
    return SelectLanguagePageView(this);
  }

  void onArButtonTap() {
    controller.updateLanguage('sv');
    controller.updateHasPickedFOrTheFirstTime(true);
    context.read<LocaleCubit>().setLocale('sv');
    if (carId == null) {
      Navigator.of(context).pushReplacementNamed(IntroCarouselPage.routeName);
    } else {
      Navigator.of(context).pushReplacementNamed(
        IntroCarouselPage.routeName,
        arguments: carId,
      );
    }
  }

  void onEnButtonTap() {
    controller.updateLanguage('en');
    if (carId == null) {
      Navigator.of(context).pushReplacementNamed(IntroCarouselPage.routeName);
    } else {
      Navigator.of(context).pushReplacementNamed(
        IntroCarouselPage.routeName,
        arguments: carId,
      );
    }
  }
}
