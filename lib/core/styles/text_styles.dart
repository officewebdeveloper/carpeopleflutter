import 'package:flutter/material.dart';

import 'package:swappy/core/app_constants/app_consts.dart';
import 'package:swappy/core/colors/app_colors.dart';

class TextStyles {
  static TextStyle textTitle = const TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textTitleColor,
    fontFamily: AppConsts.fontFamily,
  );

  static const TextStyle textLogo = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.normal,
    fontFamily: 'FredokaOne',
    color: AppColors.accentColor,
  );

  static TextStyle textMedium = const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textTitleColor,
    fontFamily: AppConsts.fontFamily,
  );

  static TextStyle textMediumBold = const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.textTitleColor,
    fontFamily: AppConsts.fontFamily,
  );

  static TextStyle textTitleMedium = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textTitleColor,
    fontFamily: AppConsts.fontFamily,
  );

  static TextStyle textTitleMediumBold = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.textTitleColor,
    fontFamily: AppConsts.fontFamily,
  );

  static TextStyle textButtonBold = const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    fontFamily: AppConsts.fontFamily,
  );

  static TextStyle textSmallBold = const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.textTitleColor,
    fontFamily: AppConsts.fontFamily,
  );

  static TextStyle textButtonSmall = const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.accentColor,
    fontFamily: AppConsts.fontFamily,
  );

  static TextStyle textSmall = const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textTitleColor,
    fontFamily: AppConsts.fontFamily,
  );

  static TextStyle textExtraSmallBold = const TextStyle(
    fontSize: 8,
    fontWeight: FontWeight.w700,
    color: AppColors.textTitleColor,
    fontFamily: AppConsts.fontFamily,
  );

  static TextStyle textExtraLargeBold = const TextStyle(
    fontSize: 24,
    color: AppColors.textTitleColor,
    fontWeight: FontWeight.w700,
    fontFamily: AppConsts.fontFamily,
  );
}
