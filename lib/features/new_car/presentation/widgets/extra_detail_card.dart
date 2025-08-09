import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/validator.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../cubit/extra_text_cubit.dart';

class ExtraDetailCard extends StatelessWidget {
  const ExtraDetailCard({
    Key? key,
    required this.formKey,
  }) : super(key: key);

  final GlobalKey<FormBuilderState> formKey;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.margin,
        end: StyleConsts.margin,
        top: StyleConsts.margin,
      ),
      padding: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.mediumMargin,
      ),
      decoration: StyleConsts.universalDecoration,
      child: Column(
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.mediumMargin,
            ),
            alignment: AlignmentDirectional.centerStart,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const SizedBox(
                      width: StyleConsts.mediumMargin,
                    ),
                    Text(
                      locale.tellMoreAboutYourCar,
                      style: TextStyles.textTitleMediumBold,
                    ),
                  ],
                ),
                const CustomDivider(
                  verticalMargin: VerticalMargin.symmetric(
                    margin: StyleConsts.padding,
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    start: StyleConsts.mediumMargin,
                    end: StyleConsts.mediumMargin,
                  ),
                  child: Column(
                    children: [
                      BlocBuilder<ExtraTextCubit, String>(
                        builder: (context, state) {
                          //print("THETEXT: $state");
                          return FormBuilder(
                            key: formKey,
                            child: FormBuilderTextField(
                              name: "extraText",
                              initialValue: state,
                              maxLines: 6,
                              onChanged: (value) {
                                context
                                    .read<ExtraTextCubit>()
                                    .setExtraText(value ?? "");
                              },
                              validator: (value) => Validator.validateExtraText(
                                locale,
                                value,
                              ),
                              style: TextStyles.textSmall,
                              decoration:
                                  TextFieldDecoration.inputDecorationSmallText(
                                context,
                                locale.pleaseTellMoreAboutYourCar,
                              ),
                            ),
                          );
                        },
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
