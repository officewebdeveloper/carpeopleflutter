import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/text_styles.dart';

class LoginStepOneHeader extends StatelessWidget {
  const LoginStepOneHeader({
    Key? key,
    required this.isLoginWithEmail,
  }) : super(key: key);

  final bool isLoginWithEmail;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsetsDirectional.only(top: 48),
      child: Column(
        children: <Widget>[
          Text(
            isLoginWithEmail ? locale.enterEmail : locale.enterYourPhone,
            style: TextStyles.textMediumBold.copyWith(fontSize: 18),
          ),
          Container(
            width: 284,
            margin: const EdgeInsetsDirectional.only(top: 8),
            child: Text(
              locale.enterYourPhoneDetail,
              style: TextStyles.textMedium.copyWith(
                color: AppColors.textSubtitleColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
