import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../colors/app_colors.dart';

class CustomIcon extends StatelessWidget {
  const CustomIcon({
    Key? key,
    required this.icon,
    this.color,
    this.size,
  }) : super(key: key);

  final String icon;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      icon,
      width: size ?? 24,
      height: size ?? 24,
      fit: BoxFit.cover,
      color: color ?? AppColors.textTitleColor,
    );
  }
}
