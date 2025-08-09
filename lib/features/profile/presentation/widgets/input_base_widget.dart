import 'package:flutter/material.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';

class InputBaseWidget extends StatelessWidget {
  final String title;
  final Widget child;
  const InputBaseWidget({
    Key? key,
    required this.title,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: StyleConsts.mediumMargin),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 6),
              Container(
                margin: const EdgeInsetsDirectional.only(
                  start: StyleConsts.margin,
                ),
                child: Text(
                  title,
                  style: TextStyles.textMediumBold,
                ),
              ),
              child,
            ],
          ),
        ),
        const SizedBox(width: StyleConsts.mediumMargin),
      ],
    );
  }
}
