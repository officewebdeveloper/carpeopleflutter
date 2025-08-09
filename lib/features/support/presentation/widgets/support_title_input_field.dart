import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/validator.dart';

class SupportTitleInputField extends StatelessWidget {
  const SupportTitleInputField({
    Key? key,
    required AppLocalizations? locale,
    required this.titleController,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;
  final TextEditingController? titleController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(width: StyleConsts.titleMargin),
            Text(
              _locale!.title,
              style: TextStyles.textMediumBold,
            ),
          ],
        ),
        const SizedBox(height: StyleConsts.margin),
        Container(
          margin: const EdgeInsetsDirectional.only(
            start: StyleConsts.mediumMargin,
            end: StyleConsts.mediumMargin,
          ),
          child: FormBuilderTextField(
            name: "ticketTitle",
            controller: titleController,
            keyboardType: TextInputType.text,
            validator: (value) => Validator.validateTicketTitle(
              _locale!,
              value,
            ),
            decoration: TextFieldDecoration.inputDecoration(
              context,
              _locale!.enterTitle,
            ),
          ),
        )
      ],
    );
  }
}
