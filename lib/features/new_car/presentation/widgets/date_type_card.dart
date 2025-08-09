import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_checkbox.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../cubit/date_select_radio_cubit.dart';

class DateTypeCard extends StatelessWidget {
  const DateTypeCard({
    Key? key,
    required this.dateSelectType,
    required this.onAllDaysTap,
    required this.onAllWeekendsTap,
    required this.onOtherDatesTap,
  }) : super(key: key);

  final DateSelectType dateSelectType;
  final VoidCallback onAllDaysTap;
  final VoidCallback onAllWeekendsTap;
  final VoidCallback onOtherDatesTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsetsDirectional.only(
        top: StyleConsts.margin,
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      width: double.infinity,
      decoration: StyleConsts.universalDecoration,
      padding: const EdgeInsetsDirectional.only(bottom: StyleConsts.padding),
      child: Column(
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(top: StyleConsts.padding),
            alignment: AlignmentDirectional.centerStart,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const SizedBox(width: StyleConsts.mediumMargin),
                    Text(
                      locale.myCarsIsAvailable,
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
                    start: StyleConsts.margin,
                    end: StyleConsts.mediumMargin,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onAllDaysTap,
                      borderRadius:
                          BorderRadius.circular(StyleConsts.borderRadius),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: StyleConsts.margin,
                        ),
                        child: Row(
                          children: <Widget>[
                            CustomCheckBox(
                              size: 18,
                              isChecked:
                                  dateSelectType == DateSelectType.allDays,
                              margin: const EdgeInsetsDirectional.only(
                                start: StyleConsts.margin,
                                end: StyleConsts.mediumMargin,
                              ),
                              onTap: onAllDaysTap,
                            ),
                            Text(
                              locale.allDays,
                              style: TextStyles.textMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    top: StyleConsts.padding,
                    start: StyleConsts.margin,
                    end: StyleConsts.mediumMargin,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onAllWeekendsTap,
                      borderRadius:
                          BorderRadius.circular(StyleConsts.borderRadius),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: StyleConsts.margin,
                        ),
                        child: Row(
                          children: <Widget>[
                            CustomCheckBox(
                              size: 18,
                              isChecked:
                                  dateSelectType == DateSelectType.allWeekends,
                              margin: const EdgeInsetsDirectional.only(
                                start: StyleConsts.margin,
                                end: StyleConsts.mediumMargin,
                              ),
                              onTap: onAllWeekendsTap,
                            ),
                            Text(
                              locale.allWeekends,
                              style: TextStyles.textMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    top: StyleConsts.padding,
                    start: StyleConsts.margin,
                    end: StyleConsts.mediumMargin,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onOtherDatesTap,
                      borderRadius:
                          BorderRadius.circular(StyleConsts.borderRadius),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: StyleConsts.margin,
                        ),
                        child: Row(
                          children: <Widget>[
                            CustomCheckBox(
                              size: 18,
                              isChecked:
                                  dateSelectType == DateSelectType.otherDates,
                              margin: const EdgeInsetsDirectional.only(
                                start: StyleConsts.margin,
                                end: StyleConsts.mediumMargin,
                              ),
                              onTap: () {},
                            ),
                            Text(
                              locale.selectSpecificDates,
                              style: TextStyles.textMedium,
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
