import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/validator.dart';
import '../../../../core/widgets/custom_row.dart';

class UserNameInputField extends StatelessWidget {
  const UserNameInputField({
    Key? key,
    required this.nameController,
    required this.formKey,
  }) : super(key: key);

  final TextEditingController? nameController;
  final GlobalKey<FormBuilderState> formKey;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsetsDirectional.only(top: StyleConsts.largeMargin),
      child: Column(
        children: <Widget>[
          Row(
            children: [
              const SizedBox(width: StyleConsts.largeMargin),
              Text(
                locale.fullName,
                style: TextStyles.textMediumBold,
              ),
            ],
          ),
          const SizedBox(height: StyleConsts.margin),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              CustomRow(
                horizontalMargin: const HorizontalMargin.symmetric(margin: 32),
                child: FormBuilder(
                  key: formKey,
                  child: FormBuilderTextField(
                    name: "fullName",
                    keyboardType: TextInputType.text,
                    controller: nameController,
                    validator: (value) => Validator.validateName(locale, value),
                    maxLength: 255,
                    style: TextStyles.textMedium,
                    decoration: TextFieldDecoration.inputDecoration(
                      context,
                      locale.enterYourFullName,
                      errorStyle: TextStyles.textSmall.copyWith(
                        fontSize: 10,
                        color: AppColors.colorRed,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
