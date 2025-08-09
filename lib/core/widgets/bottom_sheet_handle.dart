import 'package:flutter/material.dart';

import '../colors/app_colors.dart';
import '../styles/style_consts.dart';

class BottomSheetHandle extends StatelessWidget {
  const BottomSheetHandle({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        width: 85,
        height: 5,
        margin: const EdgeInsetsDirectional.only(top: StyleConsts.margin),
        decoration: BoxDecoration(
          color: AppColors.bottomSheetHandleColor,
          borderRadius: BorderRadius.circular(3.5),
        ),
      ),
    );
  }
}
