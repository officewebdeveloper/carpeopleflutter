import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/models/app_environment.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/validator.dart';
import '../../../../core/widgets/custom_row.dart';

class PhoneInputField extends StatelessWidget {
  const PhoneInputField({
    Key? key,
    required this.phoneNumberController,
    required this.onPhoneNumberChanged,
    required this.formKey,
  }) : super(key: key);

  final TextEditingController? phoneNumberController;
  final Function(String? value) onPhoneNumberChanged;
  final GlobalKey<FormBuilderState> formKey;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsetsDirectional.only(top: 48),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: [
              const SizedBox(width: StyleConsts.largeMargin),
              Text(
                locale!.phone,
                style: TextStyles.textMediumBold,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Directionality(
            textDirection: TextDirection.ltr,
            child: CustomRow(
              horizontalMargin: const HorizontalMargin.symmetric(margin: 32),
              child: FormBuilder(
                key: formKey,
                child: FormBuilderTextField(
                  name: "phoneNumber",
                  buildCounter: null,
                  controller: phoneNumberController,
                  maxLengthEnforcement: MaxLengthEnforcement.enforced,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  onChanged: onPhoneNumberChanged,
                  scrollPadding: EdgeInsets.zero,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  validator: (value) => Validator.validatePhoneNumber(
                    locale,
                    value,
                  ),
                  maxLength:
                      AppConsts.environment == Environment.PROD ? 10 : 12,
                  textAlignVertical: TextAlignVertical.center,
                  decoration: TextFieldDecoration.inputDecorationPrefixNum(
                    context,
                    locale.enterYourPhone,
                    AppConsts.environment == Environment.PROD
                        ? SizedBox(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Container(
                                  margin: const EdgeInsetsDirectional.only(
                                    start: 12,
                                  ),
                                  child: Text(
                                    AppConsts.phonePrefix,
                                    style: TextStyles.textMediumBold.copyWith(
                                      color: AppColors.textSubtitleColor,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsetsDirectional.only(
                                    start: 12,
                                    end: 12,
                                  ),
                                  height: 20,
                                  width: 1,
                                  color: AppColors.textSubtitleColor
                                      .withOpacity(0.24),
                                )
                              ],
                            ),
                          )
                        : null,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
