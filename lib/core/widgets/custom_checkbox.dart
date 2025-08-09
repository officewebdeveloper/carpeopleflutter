import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../colors/app_colors.dart';
import '../app_constants/app_images.dart';

class CustomCheckBox extends StatelessWidget {
  final bool? isChecked;
  final EdgeInsetsGeometry margin;
  final VoidCallback? onTap;
  final double? size;
  final bool? squared;
  final bool isRed;

  const CustomCheckBox({
    Key? key,
    required this.isChecked,
    required this.margin,
    required this.onTap,
    this.size,
    this.squared,
    this.isRed = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: margin,
        height: size ?? 24,
        width: size ?? 24,
        padding: const EdgeInsets.all(4.0),
        decoration: BoxDecoration(
          color: isRed
              ? isChecked!
                  ? AppColors.accentColor
                  : AppColors.colorRed
              : isChecked!
                  ? AppColors.accentColor
                  : AppColors.inputBGColor,
          border: null,
          borderRadius: squared != null
              ? const BorderRadius.all(Radius.circular(8))
              : const BorderRadius.all(Radius.circular(13)),
        ),
        child: isRed
            ? isChecked!
                ? Image.asset(
                    AppImages.tick,
                    color: isChecked!
                        ? CupertinoColors.white
                        : CupertinoColors.systemGrey,
                  )
                : Image.asset(
                    AppImages.cross,
                    color: Colors.white,
                  )
            : isChecked!
                ? Image.asset(
                    AppImages.tick,
                    color: isChecked!
                        ? CupertinoColors.white
                        : CupertinoColors.systemGrey,
                  )
                : Container(
                    decoration: BoxDecoration(
                      color: AppColors.inputBGColor,
                      borderRadius: squared != null
                          ? const BorderRadius.all(Radius.circular(8))
                          : const BorderRadius.all(Radius.circular(13)),
                    ),
                  ),
      ),
    );
  }
}
