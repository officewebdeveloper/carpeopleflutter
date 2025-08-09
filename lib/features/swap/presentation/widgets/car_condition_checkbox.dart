import 'package:flutter/material.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_checkbox.dart';

class CarConditionCheckbox extends StatelessWidget {
  final bool isChecked;
  final String title;
  final VoidCallback onTap;
  const CarConditionCheckbox({
    Key? key,
    required this.isChecked,
    required this.title,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Row(
        children: <Widget>[
          const SizedBox(width: StyleConsts.padding),
          CustomCheckBox(
            size: 18,
            isChecked: isChecked,
            margin: const EdgeInsetsDirectional.only(
              end: StyleConsts.padding,
            ),
            onTap: onTap,
          ),
          Text(
            title,
            style: TextStyles.textSmall,
          )
        ],
      ),
    );
  }
}
