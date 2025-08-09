import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_checkbox.dart';
import '../../../../core/widgets/custom_divider.dart';

class DateOptionsCard extends StatelessWidget {
  const DateOptionsCard({
    Key? key,
    required this.datesAreFlexible,
    required this.onFlexibleDateChanged,
  }) : super(key: key);

  final bool? datesAreFlexible;
  final VoidCallback onFlexibleDateChanged;

  @override
  Widget build(BuildContext context) {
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
                      AppLocalizations.of(context)!.dateOptions,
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
                      onTap: onFlexibleDateChanged,
                      child: Padding(
                        padding: const EdgeInsets.all(StyleConsts.textMargin),
                        child: Row(
                          children: <Widget>[
                            CustomCheckBox(
                              squared: true,
                              size: 20,
                              isChecked: datesAreFlexible,
                              margin: const EdgeInsetsDirectional.only(
                                end: StyleConsts.padding,
                                start: StyleConsts.textMargin,
                              ),
                              onTap: onFlexibleDateChanged,
                            ),
                            Text(
                              AppLocalizations.of(context)!.myDatesAreFlexible,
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
