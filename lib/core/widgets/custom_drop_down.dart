import 'package:flutter/material.dart';

import '../app_constants/app_icons.dart';
import '../colors/app_colors.dart';
import '../styles/style_consts.dart';
import '../styles/text_styles.dart';
import 'custom_icon.dart';

class CustomDropDown extends StatelessWidget {
  final String title;
  final String? hint;
  final Color? hintColor;
  final double? topMargin;
  final VoidCallback onTap;
  final double? titleStartMargin;
  final TextStyle? hintTextStyle;
  final bool setError;

  const CustomDropDown({
    Key? key,
    required this.title,
    required this.hint,
    required this.onTap,
    this.hintTextStyle,
    this.hintColor,
    this.topMargin,
    this.titleStartMargin,
    this.setError = false,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: topMargin ?? StyleConsts.padding),
        Container(
          decoration: const BoxDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsetsDirectional.only(
                  start: titleStartMargin ?? StyleConsts.margin,
                  bottom: 2,
                ),
                child: Text(
                  title,
                  style: TextStyles.textMediumBold,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.inputBGColor,
                  borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                  border: Border.all(
                    color:
                        setError ? AppColors.colorRed : AppColors.borderColor2,
                  ),
                ),
                constraints: const BoxConstraints(
                  minHeight: StyleConsts.buttonHeight,
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onTap,
                    borderRadius:
                        BorderRadius.circular(StyleConsts.borderRadius),
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: StyleConsts.mediumMargin,
                        end: StyleConsts.mediumMargin,
                        top: StyleConsts.padding,
                        bottom: StyleConsts.padding,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          SizedBox(
                            width: 200,
                            child: Text(
                              hint!,
                              style: hintTextStyle ??
                                  TextStyles.textSmall.copyWith(
                                    color: hintColor ??
                                        AppColors.textSubtitleColor,
                                  ),
                            ),
                          ),
                          const CustomIcon(
                            icon: AppIcons.dropdown,
                            color: AppColors.selectiveInputIconColor,
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
