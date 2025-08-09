import 'package:flutter/material.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/widgets/widget_view.dart';
import '../widgets/app_logo_widget.dart';
import '../widgets/language_button_widget.dart';
import '../widgets/select_language_title.dart';
import 'select_language_page.dart';

class SelectLanguagePageView
    extends WidgetView<SelectLanguagePage, SelectLanguagePageController> {
  const SelectLanguagePageView(SelectLanguagePageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        children: [
          SizedBox(
            child: Column(
              children: <Widget>[
                const AppLogoWidget(),
                const SelectLanguageTitle(),
                const SizedBox(height: 40),
                // TODO: Enable swedish language button
                LanguageButtonWidget(
                  title: "Svenska",
                  flagIcon: AppImages.svgSwedishFlag,
                  onTap: state.onArButtonTap,
                ),
                LanguageButtonWidget(
                  title: "English",
                  flagIcon: AppImages.svgEnglishFlag,
                  onTap: state.onEnButtonTap,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
