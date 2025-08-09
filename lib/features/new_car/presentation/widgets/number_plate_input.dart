import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:swappy/core/styles/style_consts.dart';

import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/validator.dart';

class NumberPlateInput extends StatelessWidget {
  const NumberPlateInput({
    Key? key,
    required this.formKey,
  }) : super(key: key);

  final GlobalKey<FormBuilderState> formKey;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Column(
      children: [
        const SizedBox(height: 0),
        Container(
          decoration: const BoxDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsetsDirectional.only(
                  start: StyleConsts.margin,
                  bottom: 2,
                ),
                child: Text(
                  locale.yourCarsPlateNumber,
                  style: TextStyles.textMediumBold,
                ),
              ),
              FormBuilder(
                key: formKey,
                child: FormBuilderTextField(
                  name: "plateNumber",
                  maxLines: 1,
                  maxLength: 6,
                  validator: (value) => Validator.validateNumberPlate(
                    locale,
                    value,
                  ),
                  keyboardType: TextInputType.name,
                  style: TextStyles.textSmall,
                  decoration: TextFieldDecoration.inputDecoration(
                    context,
                    locale.pleaseEnterYourCarsPlateNumber,
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
