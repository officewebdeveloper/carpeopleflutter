import 'package:flutter/material.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_row.dart';

class InputErrorWidget extends StatelessWidget {
  const InputErrorWidget({
    Key? key,
    required this.showError,
    required this.error,
  }) : super(key: key);

  final bool showError;
  final String error;

  @override
  Widget build(BuildContext context) {
    if (showError) {
      return Container(
        margin: const EdgeInsetsDirectional.only(
          top: StyleConsts.textMargin,
        ),
        child: CustomRow(
          horizontalMargin:
              const HorizontalMargin(start: StyleConsts.mediumMargin),
          child: Text(
            error,
            style: TextStyles.textSmall.copyWith(
              color: AppColors.colorRed,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      );
    } else {
      return const Offstage();
    }
  }
}
