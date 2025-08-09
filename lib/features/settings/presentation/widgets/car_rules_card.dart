import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_checkbox.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../car_detail/presentation/widgets/cancellation_policy_bottom_sheet.dart';

class CarRulesCard extends StatelessWidget {
  const CarRulesCard({
    Key? key,
    required AppLocalizations? locale,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(bottom: StyleConsts.padding),
      width: double.infinity,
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
                  children: [
                    const SizedBox(width: StyleConsts.mediumMargin),
                    Text(
                      _locale!.rules,
                      style: TextStyles.textTitleMediumBold,
                    ),
                  ],
                ),
                const CustomDivider(
                  verticalMargin: VerticalMargin.symmetric(
                    margin: StyleConsts.padding,
                  ),
                ),
                Row(
                  children: <Widget>[
                    const SizedBox(width: StyleConsts.mediumMargin),
                    const CustomCheckBox(
                      squared: true,
                      size: 20,
                      isChecked: true,
                      margin: EdgeInsetsDirectional.only(
                        end: StyleConsts.padding,
                      ),
                      onTap: null,
                    ),
                    Text(
                      _locale!.swapper21YearOldMinimum,
                      style: TextStyles.textSmall
                          .copyWith(color: AppColors.textSubtitleColor),
                    ),
                    const SizedBox(width: StyleConsts.mediumMargin),
                  ],
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                      top: StyleConsts.padding),
                  child: Row(
                    children: <Widget>[
                      const SizedBox(width: StyleConsts.mediumMargin),
                      const CustomCheckBox(
                        squared: true,
                        size: 20,
                        isChecked: true,
                        margin: EdgeInsetsDirectional.only(
                          end: StyleConsts.padding,
                        ),
                        onTap: null,
                      ),
                      Text(
                        _locale!.swapper1YearDrivingMinimum,
                        style: TextStyles.textSmall.copyWith(
                          color: AppColors.textSubtitleColor,
                        ),
                      ),
                      const SizedBox(width: StyleConsts.mediumMargin),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    top: StyleConsts.padding,
                  ),
                  child: Row(
                    children: <Widget>[
                      const SizedBox(width: StyleConsts.mediumMargin),
                      const CustomCheckBox(
                        squared: true,
                        size: 20,
                        isChecked: true,
                        margin: EdgeInsetsDirectional.only(
                          end: StyleConsts.padding,
                        ),
                        onTap: null,
                      ),
                      Text(
                        _locale!.swappingPeriodMinimum1Day,
                        style: TextStyles.textSmall
                            .copyWith(color: AppColors.textSubtitleColor),
                      ),
                      const SizedBox(
                        width: StyleConsts.mediumMargin,
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    top: StyleConsts.padding,
                  ),
                  child: Row(
                    children: <Widget>[
                      const SizedBox(width: StyleConsts.mediumMargin),
                      const CustomCheckBox(
                        squared: true,
                        size: 20,
                        isRed: true,
                        isChecked: false,
                        margin: EdgeInsetsDirectional.only(
                          end: StyleConsts.padding,
                        ),
                        onTap: null,
                      ),
                      Text(
                        _locale!.smokingIsAllowed,
                        style: TextStyles.textSmall.copyWith(
                          color: AppColors.textSubtitleColor,
                        ),
                      ),
                      const SizedBox(width: StyleConsts.mediumMargin),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    top: StyleConsts.padding,
                  ),
                  child: Row(
                    children: <Widget>[
                      const SizedBox(width: StyleConsts.mediumMargin),
                      const CustomCheckBox(
                        squared: true,
                        size: 20,
                        isRed: true,
                        isChecked: false,
                        margin: EdgeInsetsDirectional.only(
                          end: StyleConsts.padding,
                        ),
                        onTap: null,
                      ),
                      Text(
                        _locale!.petsAreAllowed,
                        style: TextStyles.textSmall.copyWith(
                          color: AppColors.textSubtitleColor,
                        ),
                      ),
                      const SizedBox(width: StyleConsts.mediumMargin),
                    ],
                  ),
                ),
                Row(
                  children: [
                    const SizedBox(width: StyleConsts.mediumMargin),
                    Expanded(
                      child: CustomButton(
                        onTap: () {
                          showMaterialModalBottomSheet(
                            context: context,
                            backgroundColor: Colors.transparent,
                            builder: (context) =>
                                const CancellationPolicyBottomSheet(),
                          );
                        },
                        title: _locale!.cancellationPolicy,
                        width: double.infinity,
                        margin: const EdgeInsetsDirectional.only(
                          top: StyleConsts.padding,
                        ),
                        color: AppColors.lightButtonBG,
                        textColor: AppColors.textSubtitleColor,
                      ),
                    ),
                    const SizedBox(
                      width: StyleConsts.mediumMargin,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
