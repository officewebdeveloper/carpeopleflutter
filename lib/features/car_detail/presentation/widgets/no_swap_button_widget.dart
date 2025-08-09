import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';

class NoSwapButtonWidget extends StatelessWidget {
  const NoSwapButtonWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.maxFinite,
      decoration: StyleConsts.footerDecoration,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            AppLocalizations.of(context)!.youHaveAlreadyRequestedThisCar,
            style: TextStyles.textMediumBold,
          )
        ],
      ),
    );
  }
}
