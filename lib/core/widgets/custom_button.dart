import 'package:flutter/material.dart';

import '../colors/app_colors.dart';
import '../styles/style_consts.dart';
import '../styles/text_styles.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String? title;
  final double width;
  final double? height;
  final EdgeInsetsGeometry margin;
  final Color? color;
  final Color? textColor;
  final TextStyle? textStyle;

  const CustomButton({
    Key? key,
    required this.onTap,
    required this.title,
    required this.width,
    this.height,
    required this.margin,
    this.textColor,
    this.color,
    this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context).size;
    return Container(
      margin: margin,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius)),
      width: width,
      height: height ?? 48,
      child: ElevatedButton(
          style: ButtonStyle(
              elevation: MaterialStateProperty.resolveWith((states) => 0),
              backgroundColor: MaterialStateProperty.resolveWith(
                (states) => color ?? AppColors.accentColor,
              ),
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                ),
              )),
          onPressed: onTap,
          child: SizedBox(
            child: Text(
              title!,
              style: textStyle ??
                  TextStyles.textButtonBold.copyWith(
                      color: textColor ?? Colors.white,
                      fontSize: mediaQuery.width < 360
                          ? mediaQuery.width < 330
                              ? 11
                              : 12
                          : 14),
            ),
          )),
    );
  }
}
