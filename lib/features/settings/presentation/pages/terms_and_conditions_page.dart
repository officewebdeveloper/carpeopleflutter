import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/back_button.dart';
import '../widgets/car_rules_card.dart';
import '../widgets/info_android_app_bar.dart';
import '../widgets/info_ios_navigation_bar.dart';

class TermsAndConditionsPage extends StatelessWidget {
  static const String routeName = '/termsAndConditions';

  const TermsAndConditionsPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);

    return AdaptiveScaffold(
      appBar: InfoAndroidAppBar(
        title: _HeaderTitle(locale: locale),
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: InfoIOSNavigationBar(
        title: _HeaderTitle(locale: locale),
        leading: CustomBackButton(context),
      ),
      body: ListView(
        padding: const EdgeInsets.all(StyleConsts.margin),
        children: [
          const _TermsCard(),
          CarRulesCard(
            locale: locale,
          ),
        ],
      ),
    );
  }
}

class _TermsCard extends StatelessWidget {
  const _TermsCard({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.margin,
      ),
      width: double.infinity,
      decoration: StyleConsts.universalDecoration,
      child: Column(
        children: [
          const SizedBox(height: StyleConsts.mediumMargin),
          Row(
            children: [
              const SizedBox(width: StyleConsts.mediumMargin),
              Expanded(
                child: Text(
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum. Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC, making it over 2000 years old. Richard McClintock, a Latin professor at Hampden-Sydney College in Virginia, looked up one of the more obscure Latin words, consectetur, from a Lorem Ipsum passage, and going through the cites of the word in classical literature, discovered the undoubtable source. Lorem Ipsum comes from sections 1.10.32 and 1.10.33 of de Finibus Bonorum et Malorum (The Extremes of Good and Evil) by Cicero, written in 45 BC. This book is a treatise on the theory of ethics, very popular during the Renaissance. The first line of Lorem Ipsum, Lorem ipsum dolor sit amet.., comes from a line in section 1.10.32. The standard chunk of Lorem Ipsum used since the 1500s is reproduced below for those interested. Sections 1.10.32 and 1.10.33 from de Finibus Bonorum et Malorum by Cicero are also reproduced in their exact original form, accompanied by English versions from the 1914 translation by H. Rackham.",
                  style: TextStyles.textMedium,
                ),
              ),
              const SizedBox(width: StyleConsts.mediumMargin),
            ],
          ),
          const SizedBox(height: StyleConsts.mediumMargin),
        ],
      ),
    );
  }
}

class _HeaderTitle extends StatelessWidget {
  const _HeaderTitle({
    Key? key,
    required this.locale,
  }) : super(key: key);

  final AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            locale!.termsAndConditions,
            style: TextStyles.textMediumBold,
            textAlign: TextAlign.center,
          ),
          Text(
            AppConsts.termsAndConditionsUrl,
            style: TextStyles.textSmall.copyWith(
              color: AppColors.textSubtitleColor,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
