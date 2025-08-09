import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:sms_autofill/sms_autofill.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_row.dart';

class OtpCodeInputField extends StatelessWidget {
  const OtpCodeInputField({
    Key? key,
    required this.otpCodeController,
    required this.currentCode,
    required this.focusNode,
    required this.onCodeChanged,
    required this.onCodeSubmitted,
  }) : super(key: key);

  final TextEditingController? otpCodeController;
  final String? currentCode;
  final FocusNode? focusNode;
  final Function(String)? onCodeSubmitted;
  final Function(String)? onCodeChanged;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsetsDirectional.only(top: StyleConsts.largeMargin),
      child: Column(
        children: <Widget>[
          Row(
            children: [
              const SizedBox(width: StyleConsts.largeMargin),
              Text(
                locale!.verificationCode,
                style: TextStyles.textMediumBold,
              ),
            ],
          ),
          const SizedBox(height: StyleConsts.margin),
          CustomRow(
            horizontalMargin: const HorizontalMargin.symmetric(margin: 32),
            child: TextFieldPinAutoFill(
              style: TextStyles.textMedium,
              focusNode: focusNode,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: TextFieldDecoration.inputDecoration(
                context,
                locale.enterVerificationCode,
              ),
              currentCode: currentCode,
              onCodeSubmitted: onCodeSubmitted,
              onCodeChanged: onCodeChanged,
              codeLength: 6,
            ),
          ),
        ],
      ),
    );
  }
}
