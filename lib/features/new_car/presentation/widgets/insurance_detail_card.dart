import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_checkbox.dart';
import '../../../../core/widgets/custom_divider.dart';

class InsuranceDetailCard extends StatelessWidget {
  const InsuranceDetailCard({
    Key? key,
    required this.carHasInsurance,
    required this.updateInsuranceState,
  }) : super(key: key);

  final bool? carHasInsurance;
  final VoidCallback updateInsuranceState;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.margin,
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      padding: const EdgeInsets.only(bottom: StyleConsts.mediumMargin),
      decoration: StyleConsts.universalDecoration,
      child: Column(
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.mediumMargin,
            ),
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const SizedBox(width: StyleConsts.mediumMargin),
                    Text(
                      locale.insurance,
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
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius:
                          BorderRadius.circular(StyleConsts.borderRadius),
                      onTap: updateInsuranceState,
                      child: Padding(
                        padding: const EdgeInsets.all(StyleConsts.textMargin),
                        child: Row(
                          children: <Widget>[
                            CustomCheckBox(
                              squared: true,
                              size: 20,
                              isChecked: carHasInsurance,
                              margin: const EdgeInsetsDirectional.only(
                                end: StyleConsts.padding,
                                start: StyleConsts.textMargin,
                              ),
                              onTap: updateInsuranceState,
                            ),
                            Text(
                              locale.myCarIsFullyInsured,
                              style: TextStyles.textSmall,
                            )
                          ],
                        ),
                      ),
                    ),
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
