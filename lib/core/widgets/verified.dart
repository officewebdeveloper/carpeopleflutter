import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_constants/app_icons.dart';
import '../styles/style_consts.dart';

class Verified extends StatelessWidget {
  const Verified({
    Key? key,
    required this.verified,
    this.bottom = 1,
    this.end = 1,
    this.iconSize = StyleConsts.verifiedIconSize,
  }) : super(key: key);

  final bool verified;
  final double bottom;
  final double end;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return verified
        ? PositionedDirectional(
            bottom: bottom,
            end: end,
            child: SvgPicture.asset(
              AppIcons.verified,
              width: iconSize,
              height: iconSize,
            ),
          )
        : const Offstage();
  }
}
