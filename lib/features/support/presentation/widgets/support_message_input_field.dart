import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/validator.dart';

class SupportMessageInputField extends StatelessWidget {
  const SupportMessageInputField({
    Key? key,
    required AppLocalizations? locale,
    required this.messageController,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;
  final TextEditingController? messageController;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
        bottom: StyleConsts.mediumMargin,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
              bottom: StyleConsts.margin,
              start: StyleConsts.margin,
            ),
            child: Text(
              _locale!.message,
              style: TextStyles.textMediumBold,
            ),
          ),
          FormBuilderTextField(
            name: "ticketMessage",
            controller: messageController,
            maxLines: 6,
            keyboardType: TextInputType.multiline,
            validator: (value) => Validator.validateContactMessage(
              _locale!,
              value,
            ),
            decoration: TextFieldDecoration.inputDecoration(
              context,
              _locale!.enterYourMessage,
              verticalPadding: StyleConsts.mediumMargin,
            ),
          ),
        ],
      ),
    );
  }
}
