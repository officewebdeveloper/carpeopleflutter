import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_row.dart';

class OtpValidateButton extends StatelessWidget {
  const OtpValidateButton({
    Key? key,
    required this.isActive,
    required this.onValidateTap,
  }) : super(key: key);

  final bool isActive;
  final VoidCallback onValidateTap;

  @override
  Widget build(BuildContext context) {
    return CustomRow(
      horizontalMargin: const HorizontalMargin.symmetric(margin: 32),
      child: CustomButton(
        onTap: isActive ? onValidateTap : null,
        title: AppLocalizations.of(context)!.verify,
        width: double.infinity,
        margin: const EdgeInsetsDirectional.only(
          start: 0,
          end: 0,
          top: 16,
        ),
        color: isActive ? null : AppColors.lightButtonColor,
        textColor: isActive ? null : AppColors.lightButtonTextColor,
      ),
    );
  }
}
