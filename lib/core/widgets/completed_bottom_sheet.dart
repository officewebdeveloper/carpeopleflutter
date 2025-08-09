import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/styles/text_styles.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../app_constants/app_images.dart';
import '../colors/app_colors.dart';
import '../styles/style_consts.dart';
import 'custom_bottom_sheet.dart';

class CompletedBottomSheet extends StatelessWidget {
  final String title;
  final String detail;
  final VoidCallback onTap;
  const CompletedBottomSheet({
    Key? key,
    required this.title,
    required this.detail,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      children: [
        const SizedBox(height: StyleConsts.mediumMargin),
        Container(
          width: 102,
          height: 102,
          decoration: BoxDecoration(
            color: AppColors.accentColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Image.asset(
              AppImages.tick,
              width: 44,
              height: 32,
              color: AppColors.accentColor,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 26),
        Text(
          title,
          style: TextStyles.textMediumBold,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: StyleConsts.padding),
        Row(
          children: <Widget>[
            const SizedBox(width: 32),
            Expanded(
              child: Text(
                detail,
                style: TextStyles.textMedium.copyWith(height: 1.86),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(width: 32)
          ],
        ),
        const SizedBox(height: 26),
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Expanded(
              child: CustomButton(
                onTap: onTap,
                title: AppLocalizations.of(context)!.ok,
                width: double.infinity,
                margin: EdgeInsets.zero,
              ),
            ),
            const SizedBox(width: StyleConsts.mediumMargin),
          ],
        ),
        const SizedBox(height: StyleConsts.titleMargin),
      ],
    );
  }
}
