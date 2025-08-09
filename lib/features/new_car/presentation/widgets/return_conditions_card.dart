import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_checkbox.dart';
import '../../../../core/widgets/custom_divider.dart';

class ReturnConditionsCardWidget extends StatelessWidget {
  const ReturnConditionsCardWidget({
    Key? key,
    required this.carWashed,
    required this.fillTheTank,
    required this.updateCarWashStatus,
    required this.updateFillTankStatus,
  }) : super(key: key);

  final bool? carWashed;
  final bool? fillTheTank;
  final VoidCallback updateCarWashStatus;
  final VoidCallback updateFillTankStatus;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      padding: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.mediumMargin,
      ),
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.margin,
        end: StyleConsts.margin,
        bottom: StyleConsts.margin,
      ),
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
                    const SizedBox(
                      width: StyleConsts.mediumMargin,
                    ),
                    Text(
                      locale.onReturn,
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius:
                              BorderRadius.circular(StyleConsts.borderRadius),
                          onTap: updateCarWashStatus,
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Row(
                              children: <Widget>[
                                CustomCheckBox(
                                  squared: true,
                                  isChecked: carWashed,
                                  margin: const EdgeInsetsDirectional.only(
                                    end: StyleConsts.padding,
                                    start: StyleConsts.textMargin,
                                  ),
                                  onTap: updateCarWashStatus,
                                  size: 20.0,
                                ),
                                Text(
                                  locale.carWashed,
                                  style: TextStyles.textSmall,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                      // ! FILL THE TANK CHECKBOX
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius:
                              BorderRadius.circular(StyleConsts.borderRadius),
                          onTap: updateFillTankStatus,
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Row(
                              children: <Widget>[
                                CustomCheckBox(
                                  squared: true,
                                  isChecked: fillTheTank,
                                  margin: const EdgeInsetsDirectional.only(
                                    end: StyleConsts.padding,
                                    start: StyleConsts.textMargin,
                                  ),
                                  onTap: updateFillTankStatus,
                                  size: 20.0,
                                ),
                                Text(
                                  locale.fillTheTank,
                                  style: TextStyles.textSmall,
                                )
                              ],
                            ),
                          ),
                        ),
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
