import 'package:flutter/material.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';

class CarAdTagWidget extends StatelessWidget {
  final String title;
  final Color color;

  const CarAdTagWidget({
    Key? key,
    required this.title,
    required this.color,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        color: color,
      ),
      alignment: Alignment.center,
      height: 20,
      padding: const EdgeInsets.symmetric(
        horizontal: StyleConsts.padding,
      ),
      child: Container(
        margin: const EdgeInsets.only(top: 2.5),
        child: Text(
          title,
          style: TextStyles.textExtraSmallBold.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}
