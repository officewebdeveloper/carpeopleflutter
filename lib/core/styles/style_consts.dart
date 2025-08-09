import 'package:flutter/material.dart';

import '../app_constants/app_consts.dart';
import '../colors/app_colors.dart';

class StyleConsts {
  static const double borderRadius = 12;
  static const double checkboxRadius = 6.0;
  static const double textMargin = 4;
  static const double margin = 8;
  static const double padding = 12;
  static const double titleMargin = 24;
  static const double buttonHeight = 48;
  static const double iosTabHeight = 42;
  static const double bottomSheetRadius = 24;
  static const double mediumMargin = 16;
  static const double largeMargin = 48;
  static const double footerHeight = 72;

  static const double iconSize = 24;
  static const double smallIconSize = 16;

  static const double verifiedIconSize = 16;
  static const double noResultFoundVectorSize = 180;

  static BorderRadius defaultBorderRadius = BorderRadius.circular(borderRadius);

  static BoxDecoration bottomSheetBoxDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: StyleConsts.defaultBorderRadius,
    border: Border.all(
      color: Colors.black.withOpacity(0.05),
    ),
  );

  static BoxDecoration boxBorder = BoxDecoration(
    borderRadius: BorderRadius.circular(borderRadius),
    color: AppColors.inputBGColor,
    border: Border.all(
      color: AppColors.borderColor2,
    ),
  );

  static BoxDecoration boxBorder2 = BoxDecoration(
    color: AppColors.inputBGColor,
    border: Border.all(
      color: AppColors.borderColor2,
    ),
  );

  static ShapeBorder cardStyle = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(8),
    side: BorderSide(
      width: 0.7,
      color: Colors.black.withOpacity(0.02),
    ),
  );

  static BoxDecoration dividerDecoration = BoxDecoration(
    color: AppColors.dividerColor,
    border: Border.all(
      color: AppColors.dividerColor,
      width: 1,
    ),
  );

  static BoxDecoration defaultDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
    border: Border.all(
      color: AppColors.cardBorderColor,
    ),
    boxShadow: [
      BoxShadow(
        color: AppColors.boxShadowColor,
        offset: const Offset(0, 0),
        blurRadius: 2,
        spreadRadius: 0,
      ),
    ],
  );

  static BoxDecoration universalDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
    border: Border.all(
      color: AppColors.cardBorderColor,
    ),
    boxShadow: [
      BoxShadow(
        color: AppColors.boxShadowColor,
        offset: const Offset(0, 0),
        blurRadius: 2,
        spreadRadius: 0,
      ),
    ],
  );

  static BoxDecoration footerDecoration = const BoxDecoration(
    color: Colors.white,
    // boxShadow: [
    //   BoxShadow(offset: Offset(0, -2), blurRadius: 2, color: Color(0x0c1b1c1d))
    // ],
  );

  static double cardElevation = kIsWeb ? 4 : 1;
  static const double appBarElevation = 0;
}
