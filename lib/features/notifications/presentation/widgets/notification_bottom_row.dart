import 'package:flutter/material.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/text_styles.dart';

class NotificationBottomRow extends StatelessWidget {
  const NotificationBottomRow({
    Key? key,
    required String msg,
  })  : _msg = msg,
        super(key: key);

  final String _msg;

  @override
  Widget build(BuildContext context) {
    return Text(
      _msg,
      style: TextStyles.textSmall.copyWith(color: AppColors.textSubtitleColor),
    );
  }
}
