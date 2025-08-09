import 'package:flutter/material.dart';

import '../colors/app_colors.dart';
import 'style_consts.dart';
import 'text_styles.dart';

class TextFieldDecoration {
  static InputDecoration inputDecoration(
    BuildContext context,
    String label, {
    TextStyle? textStyle,
    Color? borderColor,
    Text? error,
    double? verticalPadding,
    TextStyle? errorStyle,
  }) {
    return InputDecoration(
      floatingLabelBehavior: FloatingLabelBehavior.never,
      hintText: label,
      contentPadding:
          EdgeInsets.symmetric(horizontal: 20, vertical: verticalPadding ?? 0),
      hintStyle: textStyle ??
          const TextStyle(
            color: AppColors.hintInputTextColor,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
      errorStyle: errorStyle,
      fillColor: AppColors.inputBGColor,
      focusColor: AppColors.inputBGColor,
      filled: true,
      counterText: "",
      alignLabelWithHint: true,
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: borderColor ?? Colors.black.withOpacity(0.02),
        ),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: borderColor ?? AppColors.accentColor),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
    );
  }

  static InputDecoration inputDecorationEdit(BuildContext context, String label,
      {TextStyle? textStyle,
      Color? borderColor,
      Text? error,
      double? verticalPadding}) {
    return InputDecoration(
      floatingLabelBehavior: FloatingLabelBehavior.never,
      hintText: label,
      hintStyle: textStyle ??
          TextStyles.textSmall.copyWith(
            color: AppColors.hintInputTextColor,
          ),
      contentPadding: EdgeInsets.symmetric(
        vertical: verticalPadding ?? 0,
        horizontal: 20,
      ),
      fillColor: AppColors.inputBGColor,
      focusColor: AppColors.inputBGColor,
      filled: true,
      alignLabelWithHint: true,
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.black.withOpacity(0.02),
        ),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      counterText: '',
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: borderColor ?? AppColors.accentColor),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      errorStyle: TextStyles.textSmall.copyWith(color: AppColors.colorRed),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
    );
  }

  static InputDecoration inputDecorationIcon(
    BuildContext context,
    String label,
    Widget? icon,
    Widget action, {
    TextStyle? hintStyle,
  }) {
    return InputDecoration(
      prefixIcon: icon == null
          ? null
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[icon],
            ),
      suffixIcon: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[action],
      ),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      hintText: label,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 22,
      ),
      hintStyle: hintStyle ??
          const TextStyle(
            color: AppColors.hintInputTextColor,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
      fillColor: AppColors.inputBGColor,
      focusColor: AppColors.inputBGColor,
      filled: true,
      counterText: "",
      alignLabelWithHint: true,
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.black.withOpacity(0.02),
        ),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.accentColor),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
    );
  }

  static InputDecoration inputDecorationMessage(
      BuildContext context, String label, Widget action) {
    return InputDecoration(
      suffixIcon: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          action,
        ],
      ),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      hintText: label,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 22,
      ),
      hintStyle: const TextStyle(
        color: AppColors.hintInputTextColor,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      fillColor: AppColors.inputBGColor,
      focusColor: AppColors.inputBGColor,
      filled: true,
      counterText: "",
      alignLabelWithHint: true,
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.black.withOpacity(0.02),
        ),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.accentColor),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
    );
  }

  static InputDecoration inputDecorationPrefixNum(
    BuildContext context,
    String label,
    Widget? icon, {
    Color? borderColor,
    EdgeInsetsGeometry? contentPadding = EdgeInsets.zero,
  }) {
    return InputDecoration(
      prefixIcon: icon,
      floatingLabelBehavior: FloatingLabelBehavior.never,
      hintText: label,
      contentPadding: icon != null
          ? EdgeInsets.zero
          : const EdgeInsetsDirectional.only(start: 12),
      hintStyle: const TextStyle(
        color: AppColors.hintInputTextColor,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      border: null,
      counterText: "",
      fillColor: AppColors.inputBGColor,
      focusColor: AppColors.inputBGColor,
      filled: true,
      alignLabelWithHint: true,
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: borderColor ?? Colors.black.withOpacity(0.02),
        ),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: borderColor ?? AppColors.accentColor),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
    );
  }

  static InputDecoration inputDecorationSuffix(
    BuildContext context,
    String label,
    Widget icon, {
    Color? borderColor,
  }) {
    return InputDecoration(
      suffixIcon: icon,
      floatingLabelBehavior: FloatingLabelBehavior.never,
      hintText: label,
      counter: Container(),
      contentPadding: const EdgeInsetsDirectional.only(start: 20),
      hintStyle: const TextStyle(
        color: AppColors.hintInputTextColor,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      border: null,
      counterText: "",
      fillColor: AppColors.inputBGColor,
      focusColor: AppColors.inputBGColor,
      filled: true,
      alignLabelWithHint: true,
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: borderColor ?? Colors.black.withOpacity(0.02),
        ),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: borderColor ?? AppColors.accentColor),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
    );
  }

  static InputDecoration inputDecorationSmallText(
      BuildContext context, String label,
      {Color? borderColor}) {
    return InputDecoration(
      floatingLabelBehavior: FloatingLabelBehavior.never,
      hintText: label,
      contentPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
      hintStyle: const TextStyle(
        color: AppColors.hintInputTextColor,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
      counterText: "",
      fillColor: AppColors.inputBGColor,
      focusColor: AppColors.inputBGColor,
      filled: true,
      alignLabelWithHint: true,
      enabledBorder: OutlineInputBorder(
          borderSide:
              BorderSide(color: borderColor ?? Colors.black.withOpacity(0.02)),
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius)),
      focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.accentColor),
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius)),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
    );
  }

  static InputDecoration inputDecorationBig(BuildContext context, String label,
      {Color? borderColor}) {
    return InputDecoration(
      floatingLabelBehavior: FloatingLabelBehavior.never,
      hintText: label,
      contentPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
      hintStyle: const TextStyle(
        color: AppColors.hintInputTextColor,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
      fillColor: AppColors.inputBGColor,
      focusColor: AppColors.inputBGColor,
      filled: true,
      counterText: "",
      alignLabelWithHint: true,
      enabledBorder: OutlineInputBorder(
          borderSide:
              BorderSide(color: borderColor ?? Colors.black.withOpacity(0.02)),
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius)),
      focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.accentColor),
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius)),
      errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.colorRed),
          borderRadius: BorderRadius.circular(StyleConsts.borderRadius)),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.colorRed),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
    );
  }
}
