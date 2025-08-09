import 'package:flutter/material.dart';

import '../colors/app_colors.dart';
import '../enums/confirmation_action.dart';
import '../styles/style_consts.dart';
import '../styles/text_styles.dart';
import 'bottom_sheet_handle.dart';
import 'custom_button.dart';
import 'custom_divider.dart';

class ConfirmationBottomSheet extends StatelessWidget {
  final ConfirmationAction confirmationAction;
  final String title;
  final String message;
  final String yesTitle;
  final String noTitle;
  final VoidCallback yesAction;
  final VoidCallback noAction;
  const ConfirmationBottomSheet({
    Key? key,
    required this.confirmationAction,
    required this.title,
    required this.message,
    required this.yesTitle,
    required this.noTitle,
    required this.yesAction,
    required this.noAction,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
            const SizedBox(height: StyleConsts.padding),
            Row(
              children: <Widget>[
                const SizedBox(width: StyleConsts.mediumMargin),
                Text(
                  title,
                  style: TextStyles.textTitleMediumBold,
                ),
              ],
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            Row(
              children: <Widget>[
                const SizedBox(width: StyleConsts.mediumMargin),
                Expanded(
                  child: Text(
                    message,
                    style: TextStyles.textMedium.copyWith(
                      color: AppColors.textSubtitleColor,
                    ),
                  ),
                ),
                const SizedBox(width: StyleConsts.mediumMargin),
              ],
            ),
            const SizedBox(height: 24),
            const CustomDivider(
              verticalMargin: VerticalMargin(
                bottom: StyleConsts.padding,
              ),
            ),
            Row(
              children: <Widget>[
                const SizedBox(width: StyleConsts.padding),
                Expanded(
                  child: CustomButton(
                    onTap: () {
                      noAction();

                      Navigator.of(context).pop();
                    },
                    title: noTitle,
                    width: double.infinity,
                    margin: const EdgeInsetsDirectional.only(
                      end: StyleConsts.margin,
                    ),
                    color: AppColors.lightButtonBG,
                    textColor: AppColors.textSubtitleColor,
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    onTap: () {
                      Navigator.of(context).pop();
                      yesAction();
                    },
                    title: yesTitle,
                    width: double.infinity,
                    margin: const EdgeInsetsDirectional.only(
                      start: StyleConsts.margin,
                    ),
                    color: _getConfirmationColor(),
                  ),
                ),
                const SizedBox(width: StyleConsts.padding),
              ],
            ),
            const SizedBox(height: StyleConsts.padding),
          ],
        ),
      ),
    );
  }

  Color _getConfirmationColor() {
    switch (confirmationAction) {
      case ConfirmationAction.confirm:
        return AppColors.accentColor;
      case ConfirmationAction.delete:
        return AppColors.colorRed;
      case ConfirmationAction.hibernate:
        return AppColors.orangeColor;
      default:
        return AppColors.accentColor;
    }
  }
}
