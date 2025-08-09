import 'package:flutter/material.dart';

import '../styles/style_consts.dart';
import '../styles/text_styles.dart';

class CustomBadge extends StatelessWidget {
  const CustomBadge({
    Key? key,
    required this.title,
    required this.color,
  }) : super(key: key);

  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      ),
      padding: const EdgeInsetsDirectional.only(
        start: StyleConsts.padding,
        end: StyleConsts.padding,
        bottom: 1,
      ),
      child: Text(
        title,
        style: TextStyles.textSmall.copyWith(
          color: Colors.white,
        ),
      ),
    );
  }
}
