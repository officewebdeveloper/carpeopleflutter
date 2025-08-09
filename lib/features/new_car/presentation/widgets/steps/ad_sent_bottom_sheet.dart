import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/app_constants/app_images.dart';
import '../../../../../core/colors/app_colors.dart';
import '../../../../../core/styles/style_consts.dart';
import '../../../../../core/styles/text_styles.dart';
import '../../../../../core/widgets/bottom_sheet_handle.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_row.dart';

class AdSentBottomSheet extends StatelessWidget {
  final VoidCallback onTap;
  const AdSentBottomSheet({
    Key? key,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const BottomSheetHandle(),
            const SizedBox(height: 40),
            Container(
              width: 114,
              height: 114,
              decoration: BoxDecoration(
                color: AppColors.accentColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Image.asset(
                  AppImages.tick,
                  width: 48,
                  height: 34,
                  color: AppColors.accentColor,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              locale.adWasSubmittedSuccessfuly,
              style: TextStyles.textMediumBold,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: StyleConsts.margin),
            Row(
              children: <Widget>[
                const SizedBox(width: 32),
                Expanded(
                  child: Text(
                    locale.yourAdIsBeingReviewed,
                    style: TextStyles.textMedium.copyWith(
                      color: AppColors.textSubtitleColor,
                      height: 1.86,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 32)
              ],
            ),
            const SizedBox(height: 28),
            CustomRow(
              horizontalMargin: const HorizontalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
              child: CustomButton(
                onTap: onTap,
                title: locale.checkAvailableCars,
                width: double.infinity,
                margin: EdgeInsets.zero,
              ),
            ),
            const SizedBox(height: StyleConsts.padding),
          ],
        ),
      ),
    );
  }
}
