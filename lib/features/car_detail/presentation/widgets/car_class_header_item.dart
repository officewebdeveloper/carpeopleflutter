
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';

class CarClassItemHeader extends StatelessWidget {
  const CarClassItemHeader({
    Key? key,
    required this.locale,
  }) : super(key: key);

  final AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          Expanded(
            child: Center(
              child: Text(
                locale!.className,
                style: TextStyles.textMediumBold,
              ),
            ),
          ),
          Container(
            width: 1,
            height: 64,
            decoration: StyleConsts.dividerDecoration,
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  locale!.fromUppercase,
                  style: TextStyles.textMediumBold,
                ),
                Text(
                  " (${locale!.currency})",
                  style: TextStyles.textSmall,
                ),
              ],
            ),
          ),
          Container(
            width: 1,
            height: 64,
            decoration: StyleConsts.dividerDecoration,
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  locale!.toUppercase,
                  style: TextStyles.textMediumBold,
                ),
                Text(
                  " (${locale!.currency})",
                  style: TextStyles.textSmall,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}