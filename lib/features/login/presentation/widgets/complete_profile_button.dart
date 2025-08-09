import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_row.dart';

class CompleteProfileButton extends StatelessWidget {
  const CompleteProfileButton({
    Key? key,
    required this.isActive,
    required this.onCompleteProfileTap,
  }) : super(key: key);

  final bool isActive;
  final VoidCallback onCompleteProfileTap;

  @override
  Widget build(BuildContext context) {
    return CustomRow(
      horizontalMargin: const HorizontalMargin.symmetric(margin: 32),
      child: CustomButton(
        onTap: isActive ? onCompleteProfileTap : null,
        title: AppLocalizations.of(context)!.completeProfile,
        width: double.infinity,
        margin: const EdgeInsetsDirectional.only(bottom: 16),
        color: isActive ? null : AppColors.lightButtonColor,
        textColor: isActive ? null : AppColors.lightButtonTextColor,
      ),
    );
  }
}
