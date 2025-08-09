import 'package:flutter/material.dart';

import '../styles/style_consts.dart';
import 'custom_button.dart';
import 'custom_divider.dart';

class CustomFooter extends StatelessWidget {
  const CustomFooter({
    Key? key,
    required this.onTap,
    required this.title,
    this.buttonColor,
  }) : super(key: key);

  final VoidCallback onTap;
  final String title;
  final Color? buttonColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const CustomDivider(),
        Container(
          height: StyleConsts.footerHeight,
          width: double.maxFinite,
          decoration: StyleConsts.footerDecoration,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                onTap: onTap,
                title: title,
                height: StyleConsts.buttonHeight,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(
                  horizontal: StyleConsts.padding,
                  vertical: StyleConsts.padding,
                ),
                color: buttonColor,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
