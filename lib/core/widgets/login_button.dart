import 'package:flutter/material.dart';

import '../colors/app_colors.dart';
import '../styles/text_styles.dart';

class LoginButton extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry? padding;
  final String icon;
  final double width;

  const LoginButton({
    Key? key,
    required this.onTap,
    required this.title,
    required this.icon,
    required this.margin,
    this.padding,
    required this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 48,
      margin: margin,
      padding: padding ?? const EdgeInsets.all(0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: ElevatedButton(
        style: ButtonStyle(
            overlayColor:
                MaterialStateProperty.resolveWith((states) => Colors.grey[300]),
            elevation: MaterialStateProperty.resolveWith((states) => 0),
            backgroundColor: MaterialStateProperty.resolveWith(
                (states) => AppColors.primaryColor),
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  side: const BorderSide(
                    color: AppColors.borderColor,
                  )),
            )),
        onPressed: onTap,
        child: Row(
          children: <Widget>[
            Container(
              margin: const EdgeInsetsDirectional.only(start: 10),
              child: Image.asset(
                icon,
                width: 24,
                height: 24,
              ),
            ),
            Row(
              children: [
                const SizedBox(width: 45.0),
                SizedBox(
                  height: 20,
                  child: Text(
                    title,
                    style: TextStyles.textMediumBold,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
