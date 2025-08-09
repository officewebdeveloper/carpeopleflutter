import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../features/swap/presentation/widgets/swap_custom_divider.dart';
import '../colors/app_colors.dart';
import '../enums/alert_type.dart';
import '../styles/style_consts.dart';
import '../styles/text_styles.dart';
import 'custom_button.dart';
import 'custom_row.dart';

class CustomAlertSheet extends StatelessWidget {
  const CustomAlertSheet({
    Key? key,
    required AlertType alertType,
    required String title,
    required String description,
    required VoidCallback btnTap,
    required String btnTitle,
    bool? hasBackButton,
    Column? customWidgets,
    TextStyle? descriptionStyle,
  })  : _alertType = alertType,
        _title = title,
        _description = description,
        _btnTap = btnTap,
        _btnTitle = btnTitle,
        _hasBackButton = hasBackButton,
        _customWidgets = customWidgets,
        _descriptionStyle = descriptionStyle,
        super(key: key);

  final AlertType _alertType;
  final String _title;
  final String _description;
  final VoidCallback _btnTap;
  final String _btnTitle;
  final bool? _hasBackButton;
  final Column? _customWidgets;
  final TextStyle? _descriptionStyle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(StyleConsts.bottomSheetRadius),
            topRight: Radius.circular(StyleConsts.bottomSheetRadius)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.center,
            child: Container(
              alignment: Alignment.center,
              margin: const EdgeInsetsDirectional.only(top: 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3.5),
                color: const Color(0xffF1F2F3),
                border: null,
              ),
              width: 85,
              height: 5,
            ),
          ),
          const SizedBox(height: 12),
          CustomRow(
            horizontalMargin: const HorizontalMargin.symmetric(margin: 16),
            child: Text(
              _title,
              style: TextStyles.textMediumBold,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SwapCustomDivider(
            margin: EdgeInsetsDirectional.only(top: 12, bottom: 12),
          ),
          CustomRow(
            horizontalMargin: const HorizontalMargin.symmetric(margin: 16),
            child: Text(
              _description,
              style: _descriptionStyle ?? TextStyles.textSmall,
            ),
          ),
          if (_customWidgets != null)
            CustomRow(
              horizontalMargin: const HorizontalMargin.symmetric(margin: 16),
              child: _customWidgets!,
            ),
          const SwapCustomDivider(
            margin: EdgeInsetsDirectional.only(top: 12, bottom: 12),
          ),
          CustomRow(
            horizontalMargin: const HorizontalMargin.symmetric(margin: 12),
            child: (_hasBackButton != null && _hasBackButton!)
                ? Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          title: AppLocalizations.of(context)!.cancel,
                          onTap: () {
                            Navigator.pop(context);
                          },
                          width: double.infinity,
                          margin: const EdgeInsetsDirectional.only(end: 5),
                          color: AppColors.lightButtonBG,
                          textColor: AppColors.textSubtitleColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CustomButton(
                          title: _btnTitle,
                          onTap: _btnTap,
                          width: double.infinity,
                          margin: const EdgeInsetsDirectional.only(start: 5),
                          color: _getAlertColor(_alertType),
                        ),
                      ),
                    ],
                  )
                : CustomButton(
                    title: _btnTitle,
                    onTap: _btnTap,
                    width: double.infinity,
                    margin: EdgeInsets.zero,
                    color: _getAlertColor(_alertType),
                  ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Color _getAlertColor(AlertType alertType) {
    switch (alertType) {
      case AlertType.info:
        return AppColors.greenColor;
      case AlertType.warning:
        return AppColors.accentColor;
      case AlertType.alert:
        return AppColors.orangeColor;
      default:
        return AppColors.greenColor;
    }
  }
}
