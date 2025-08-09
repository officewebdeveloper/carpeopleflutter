import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_row.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({
    Key? key,
    required this.isActive,
    required this.onLoginClicked,
  }) : super(key: key);

  final bool isActive;
  final VoidCallback onLoginClicked;

  @override
  Widget build(BuildContext context) {
    return CustomRow(
      horizontalMargin: const HorizontalMargin.symmetric(margin: 32),
      child: CustomButton(
        onTap: isActive ? onLoginClicked : null,
        title: AppLocalizations.of(context)!.continueText,
        width: double.infinity,
        margin: const EdgeInsetsDirectional.only(
          start: 0,
          end: 0,
          top: StyleConsts.mediumMargin,
          bottom: StyleConsts.mediumMargin,
        ),
        color: isActive ? null : AppColors.lightButtonColor,
        textColor: isActive ? null : AppColors.lightButtonTextColor,
      ),
    );
  }
}
