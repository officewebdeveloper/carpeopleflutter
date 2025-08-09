import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/enums/validation_error.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';

class EmailInputField extends StatelessWidget {
  const EmailInputField({
    Key? key,
    required this.emailController,
    required this.onEmailChanged,
    required this.validationError,
  }) : super(key: key);

  final TextEditingController? emailController;
  final Function(String value) onEmailChanged;
  final Function(ValidationError? validationError) validationError;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsetsDirectional.only(top: 50),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(start: 47, bottom: 10),
            child: Text(
              locale!.email,
              style: TextStyles.textMediumBold,
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 30,
            ),
            child: TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              onChanged: onEmailChanged,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              textAlignVertical: TextAlignVertical.center,
              decoration: TextFieldDecoration.inputDecoration(
                context,
                locale.enterEmail,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
