import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../colors/app_colors.dart';
import '../styles/text_field_decoration.dart';
import '../styles/text_styles.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String title;
  final String hint;
  final TextInputType type;
  final String? errorText;
  final List<TextInputFormatter>? formatter;
  final int? maxLength;
  final Function(String value)? onChanged;

  const CustomTextField({
    Key? key,
    required this.controller,
    required this.title,
    required this.hint,
    required this.type,
    this.formatter,
    this.errorText,
    this.maxLength,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          alignment: Alignment.centerLeft,
          margin:
              const EdgeInsetsDirectional.only(start: 18, bottom: 7, top: 18),
          child: Text(
            title,
            style: TextStyles.textMediumBold,
          ),
        ),
        TextField(
          controller: controller,
          keyboardType: type,
          buildCounter: null,
          style: TextStyles.textSmall.copyWith(
            color: AppColors.textSubtitleColor,
          ),
          maxLength: maxLength,
          onChanged: onChanged,
          decoration: TextFieldDecoration.inputDecorationSmallText(
              context, hint,
              borderColor: errorText != null ? AppColors.colorRed : null),
          inputFormatters: formatter,
        ),
        if (errorText != null)
          Row(
            children: [
              const SizedBox(width: 26),
              Container(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  errorText!,
                  style: TextStyles.textSmall.copyWith(
                    color: AppColors.colorRed,
                  ),
                ),
              ),
            ],
          )
      ],
    );
  }
}
