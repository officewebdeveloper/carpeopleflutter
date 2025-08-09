import 'package:flutter/material.dart';

import '../../../../core/styles/style_consts.dart';

class SwapCustomDivider extends StatelessWidget {
  const SwapCustomDivider({
    Key? key,
    required this.margin,
  }) : super(key: key);

  final EdgeInsetsDirectional margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      height: 1,
      decoration: StyleConsts.dividerDecoration,
    );
  }
}
