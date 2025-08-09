import 'package:flutter/material.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';

class LanguageButtonWidget extends StatelessWidget {
  const LanguageButtonWidget({
    Key? key,
    required this.title,
    required this.flagIcon,
    required this.onTap,
    this.style,
  }) : super(key: key);

  final String title;
  final String flagIcon;
  final TextStyle? style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        top: 16,
        start: 32,
        end: 32,
      ),
      width: double.infinity,
      height: StyleConsts.buttonHeight,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
          color: AppColors.inputBGColor,
          border: Border.all(
            color: AppColors.borderColor2,
          )),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
          child: Stack(
            children: <Widget>[
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Container(
                  margin: const EdgeInsetsDirectional.only(start: 24),
                  child: Image.asset(
                    flagIcon,
                    width: 24,
                    height: 24,
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional.center,
                child: Text(title,
                    style: style ??
                        TextStyles.textMedium.copyWith(
                          color: AppColors.textSubtitleColor,
                        )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
