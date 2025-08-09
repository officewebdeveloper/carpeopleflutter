import 'package:flutter/material.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../swap/presentation/widgets/swap_request_step_two.dart';
import 'car_condition_page.dart';

class CarConditionPageView extends StatelessView<CarConditionPage> {
  const CarConditionPageView(CarConditionPage widget, {Key? key})
      : super(widget, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: widget.getPageTitle(),
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: widget.getPageTitle(),
        leading: CustomBackButton(context),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: <Widget>[
                      Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: StyleConsts.margin,
                        ),
                        child: CustomCard(
                          topMargin: StyleConsts.margin,
                          bottomMargin: 0,
                          bottomPadding: 0,
                          topPadding: 0,
                          width: double.infinity,
                          decoration: StyleConsts.universalDecoration,
                          children: [
                            const SizedBox(height: StyleConsts.mediumMargin),
                            Container(
                              margin: const EdgeInsetsDirectional.only(
                                start: StyleConsts.mediumMargin,
                                end: StyleConsts.mediumMargin,
                              ),
                              child: Text(
                                widget.locale!.bodyCondition,
                                style: TextStyles.textMediumBold,
                              ),
                            ),
                            const CustomDivider(
                              verticalMargin: VerticalMargin.symmetric(
                                margin: StyleConsts.padding,
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: StyleConsts.mediumMargin,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  if (widget.carCondition!.bodyCondition
                                          .toCarCondition() !=
                                      CarConditionType.NO_SCRATCHES)
                                    Text(
                                      widget.conditionTitle(widget
                                          .carCondition!.bodyCondition
                                          .toCarCondition()),
                                      style: TextStyles.textSmallBold,
                                    ),
                                  if (widget.carCondition!.bodyCondition
                                          .toCarCondition() !=
                                      CarConditionType.NO_SCRATCHES)
                                    const SizedBox(
                                      height: StyleConsts.textMargin,
                                    ),
                                  Text(
                                    widget.carCondition!.bodyCondition
                                                .toCarCondition() ==
                                            CarConditionType.NO_SCRATCHES
                                        ? widget.locale!.noScratchesOrDents
                                        : widget.carCondition!.bodyAbout!,
                                    style: TextStyles.textSmall,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: StyleConsts.mediumMargin),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: StyleConsts.margin),
                        child: CustomCard(
                          topMargin: StyleConsts.margin,
                          bottomMargin: 0,
                          bottomPadding: 0,
                          topPadding: 0,
                          width: double.infinity,
                          decoration: StyleConsts.universalDecoration,
                          children: [
                            const SizedBox(height: StyleConsts.mediumMargin),
                            Container(
                              margin: const EdgeInsetsDirectional.only(
                                start: StyleConsts.mediumMargin,
                                end: StyleConsts.mediumMargin,
                              ),
                              child: Text(
                                widget.locale!.wheelsCondition,
                                style: TextStyles.textMediumBold,
                              ),
                            ),
                            const CustomDivider(
                              verticalMargin: VerticalMargin.symmetric(
                                margin: StyleConsts.padding,
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: StyleConsts.mediumMargin,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  if (widget.carCondition!.wheelsCondition
                                          .toCarCondition() !=
                                      CarConditionType.NO_SCRATCHES)
                                    Text(
                                      widget.conditionTitle(widget
                                          .carCondition!.wheelsCondition
                                          .toCarCondition()),
                                      style: TextStyles.textSmallBold,
                                    ),
                                  if (widget.carCondition!.wheelsCondition
                                          .toCarCondition() !=
                                      CarConditionType.NO_SCRATCHES)
                                    const SizedBox(
                                      height: StyleConsts.textMargin,
                                    ),
                                  Text(
                                    widget.carCondition!.wheelsCondition
                                                .toCarCondition() ==
                                            CarConditionType.NO_SCRATCHES
                                        ? widget.locale!.noScratchesOrDents
                                        : widget.carCondition!.wheelsAbout!,
                                    style: TextStyles.textSmall,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: StyleConsts.mediumMargin,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: StyleConsts.margin,
                        ),
                        child: CustomCard(
                          topMargin: StyleConsts.margin,
                          bottomMargin: 0,
                          bottomPadding: 0,
                          topPadding: 0,
                          width: double.infinity,
                          decoration: StyleConsts.universalDecoration,
                          children: [
                            const SizedBox(height: StyleConsts.mediumMargin),
                            Container(
                              margin: const EdgeInsetsDirectional.only(
                                start: StyleConsts.mediumMargin,
                                end: StyleConsts.mediumMargin,
                              ),
                              child: Text(
                                widget.locale!.interiorCondition,
                                style: TextStyles.textMediumBold,
                              ),
                            ),
                            const CustomDivider(
                              verticalMargin: VerticalMargin.symmetric(
                                margin: StyleConsts.padding,
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: StyleConsts.mediumMargin,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  if (widget.carCondition!.interiorCondition
                                          .toCarCondition() ==
                                      CarConditionType.IMPERFECTIONS)
                                    Text(
                                      widget.conditionTitle(widget
                                          .carCondition!.interiorCondition
                                          .toCarCondition()),
                                      style: TextStyles.textSmallBold,
                                    ),
                                  if (widget.carCondition!.interiorCondition
                                          .toCarCondition() ==
                                      CarConditionType.IMPERFECTIONS)
                                    const SizedBox(
                                      height: StyleConsts.textMargin,
                                    ),
                                  Text(
                                    widget.carCondition!.interiorCondition
                                                .toCarCondition() ==
                                            CarConditionType.NO_IMPERFECTIONS
                                        ? widget.locale!.noImperfections
                                        : widget.carCondition!.interiorAbout !=
                                                    null &&
                                                widget.carCondition!
                                                    .interiorAbout!.isNotEmpty
                                            ? widget
                                                .carCondition!.interiorAbout!
                                            : widget.locale!.noImperfections,
                                    style: TextStyles.textSmall,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: StyleConsts.mediumMargin),
                          ],
                        ),
                      ),
                      if (widget.swapRules != null &&
                          widget.swapRules!.isNotEmpty)
                        Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: StyleConsts.margin,
                          ),
                          child: CustomCard(
                            topMargin: StyleConsts.margin,
                            bottomMargin: 0,
                            width: double.infinity,
                            decoration: StyleConsts.universalDecoration,
                            children: [
                              Row(
                                children: <Widget>[
                                  const SizedBox(
                                      width: StyleConsts.mediumMargin),
                                  Text(
                                    widget.locale!.hostRules,
                                    style: TextStyles.textMediumBold,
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
                                  const SizedBox(
                                    width: StyleConsts.mediumMargin,
                                  ),
                                  Expanded(
                                    child: Text(
                                      widget.swapRules ?? '',
                                      style: TextStyles.textSmall,
                                    ),
                                  ),
                                  const SizedBox(
                                      width: StyleConsts.mediumMargin),
                                ],
                              ),
                            ],
                          ),
                        )
                    ],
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
