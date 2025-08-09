import 'package:flutter/material.dart';

import '../../../../core/colors/app_colors.dart';

class CarouselDot extends StatelessWidget {
  const CarouselDot(
    this.isSelected, {
    Key? key,
  }) : super(key: key);

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isSelected ? 10 : 8,
      height: isSelected ? 10 : 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected
            ? AppColors.accentColor
            : AppColors.introUnselectedDotColor,
      ),
    );
  }
}
