import 'package:flutter/material.dart';

import '../app_constants/app_icons.dart';
import 'custom_icon.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton(
    this.parentContext, {
    Key? key,
    this.customAction,
  }) : super(key: key);

  final BuildContext parentContext;
  final VoidCallback? customAction;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const CustomIcon(icon: AppIcons.arrowBack),
      onPressed: () {
        if (customAction != null) {
          customAction!();
        }
        Navigator.of(parentContext).maybePop();
      },
    );
  }
}
