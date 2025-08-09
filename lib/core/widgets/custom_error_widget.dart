import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../colors/app_colors.dart';
import '../styles/style_consts.dart';
import '../styles/text_styles.dart';
import 'custom_button.dart';

class CustomErrorWidget extends StatelessWidget {
  final bool? hasImage;
  final String? svgImage;
  final double? svgWidth;
  final double? svgHeight;
  final String title;
  final String message;
  final String? firstButtonTitle;
  final String? secondButtonTitle;
  final VoidCallback? firstOnTap;
  final VoidCallback? secondOnTap;
  final Color? secondButtonColor;
  final Color? secondButtonTextColor;

  const CustomErrorWidget({
    Key? key,
    this.svgImage,
    this.svgWidth,
    this.svgHeight,
    required this.title,
    required this.message,
    this.hasImage,
    this.firstButtonTitle,
    this.secondButtonTitle,
    this.firstOnTap,
    this.secondOnTap,
    this.secondButtonColor,
    this.secondButtonTextColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.all(StyleConsts.mediumMargin),
              child: Column(
                children: <Widget>[
                  if (hasImage == null)
                    SvgPicture.asset(
                      svgImage!,
                      width: svgWidth,
                      height: svgHeight,
                    )
                  else
                    const Offstage(),
                  const SizedBox(height: 32),
                  Text(
                    title,
                    style: TextStyles.textTitleMediumBold,
                  ),
                  Container(
                    margin: const EdgeInsetsDirectional.only(
                      top: StyleConsts.margin,
                      start: StyleConsts.mediumMargin,
                      end: StyleConsts.mediumMargin,
                    ),
                    width: 290,
                    alignment: Alignment.topCenter,
                    child: Text(
                      message,
                      style: TextStyles.textSmall.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  if (firstButtonTitle != null)
                    CustomButton(
                      onTap: firstOnTap,
                      title: firstButtonTitle,
                      width: 310,
                      margin: const EdgeInsetsDirectional.only(
                        top: StyleConsts.mediumMargin,
                      ),
                    ),
                  if (secondOnTap != null)
                    CustomButton(
                      onTap: secondOnTap,
                      title: secondButtonTitle,
                      width: 310,
                      margin: const EdgeInsetsDirectional.only(
                        top: StyleConsts.padding,
                      ),
                      color: secondButtonColor ?? AppColors.lightButtonBG,
                      textColor: secondButtonTextColor ??
                          AppColors.lightButtonTextColor,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
