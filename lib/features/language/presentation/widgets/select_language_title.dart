import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';

class SelectLanguageTitle extends StatelessWidget {
  const SelectLanguageTitle({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(top: StyleConsts.margin),
      child: Text(
        AppLocalizations.of(context)!.selectYourPrefferedLanguage,
        style: TextStyles.textMedium.copyWith(
          color: AppColors.textSubtitleColor,
        ),
      ),
    );
  }
}
