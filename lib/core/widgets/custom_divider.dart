import 'package:flutter/material.dart';

import '../colors/app_colors.dart';
import '../models/vertical_margin.dart';

export '../models/vertical_margin.dart';

class CustomDivider extends StatelessWidget {
  final VerticalMargin verticalMargin;
  const CustomDivider({
    Key? key,
    this.verticalMargin = const VerticalMargin(top: 0, bottom: 0),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: verticalMargin.top),
        Container(
          width: double.infinity,
          height: 1,
          decoration: BoxDecoration(
            color: AppColors.dividerColor,
            border: Border.all(color: AppColors.dividerColor),
          ),
        ),
        SizedBox(height: verticalMargin.bottom),
      ],
    );
  }
}
