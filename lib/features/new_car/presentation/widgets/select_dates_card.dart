import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../cubit/available_dates_cubit.dart';
import '../cubit/date_select_radio_cubit.dart';
import 'date_range_picker_widget.dart';

class SelectDatesCard extends StatelessWidget {
  const SelectDatesCard({
    Key? key,
    required this.dateSelectType,
    required this.showDateSelect,
    required this.dates,
    required this.newDateType,
    required this.minValue,
    required this.itemIndex,
    required this.maxValue,
    required this.lastFrom,
    required this.lastTo,
    required this.onDateEditTap,
    required this.onAddDateTap,
    required this.onEmptyDateWidgetTap,
    required this.closeDateSelectTap,
    required this.dateRangeController,
  }) : super(key: key);

  final DateSelectType dateSelectType;
  final bool showDateSelect;
  final List<Map<String, DateTime?>> dates;
  final int? newDateType;
  final DateTime? minValue;
  final int? itemIndex;
  final DateTime? maxValue;
  final DateTime? lastFrom;
  final DateTime? lastTo;
  final Function(int index) onDateEditTap;
  final VoidCallback onAddDateTap;
  final VoidCallback onEmptyDateWidgetTap;
  final VoidCallback closeDateSelectTap;
  final DateRangePickerController dateRangeController;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return dateSelectType == DateSelectType.otherDates
        ? Container(
            width: double.infinity,
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.margin,
              bottom: StyleConsts.padding,
              start: StyleConsts.margin,
              end: StyleConsts.margin,
            ),
            padding: const EdgeInsetsDirectional.only(
              bottom: StyleConsts.mediumMargin,
            ),
            decoration: StyleConsts.universalDecoration,
            child: AnimatedSize(
              duration: const Duration(
                milliseconds: AppConsts.animationDefault,
              ),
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
                        Container(
                          margin: const EdgeInsetsDirectional.only(
                            start: StyleConsts.mediumMargin,
                          ),
                          child: Text(
                            locale!.selectDates,
                            style: TextStyles.textTitleMediumBold,
                          ),
                        ),
                        const CustomDivider(
                          verticalMargin: VerticalMargin.symmetric(
                            margin: StyleConsts.padding,
                          ),
                        ),
                        showDateSelect
                            ? DateRangePickerWidget(
                                newDateType: newDateType,
                                closeDateSelect: closeDateSelectTap,
                                index: itemIndex,
                                minValue: minValue,
                                maxValue: maxValue,
                                lastFrom: lastFrom,
                                lastTo: lastTo,
                                dateRangeController: dateRangeController,
                              )
                            : Column(
                                children: <Widget>[
                                  BlocBuilder<AvailableDatesCubit,
                                      AvailableDatesState>(
                                    builder: (context, state) {
                                      if (state is AvailableDatesLoaded) {
                                        dates.clear();
                                        dates.addAll(state.dates);
                                        if (dates.isEmpty) {
                                          return _EmptyDateWidget(
                                            onEmptyDateWidgetTap:
                                                onEmptyDateWidgetTap,
                                          );
                                        } else {
                                          return _FullDatesWidget(
                                            dates: dates,
                                            onDateEditTap: onDateEditTap,
                                          );
                                        }
                                      } else {
                                        if (dates.isEmpty) {
                                          return _EmptyDateWidget(
                                            onEmptyDateWidgetTap:
                                                onEmptyDateWidgetTap,
                                          );
                                        } else {
                                          return _FullDatesWidget(
                                            dates: dates,
                                            onDateEditTap: onDateEditTap,
                                          );
                                        }
                                      }
                                    },
                                  ),
                                  const CustomDivider(
                                    verticalMargin: VerticalMargin.symmetric(
                                      margin: StyleConsts.padding,
                                    ),
                                  ),
                                  CustomButton(
                                    onTap: onAddDateTap,
                                    title: locale.addDate,
                                    width: double.maxFinite,
                                    color: AppColors.greenColor,
                                    margin: const EdgeInsetsDirectional.only(
                                      start: StyleConsts.mediumMargin,
                                      end: StyleConsts.mediumMargin,
                                    ),
                                  ),
                                ],
                              )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        : const Offstage();
  }
}

class _FullDatesWidget extends StatelessWidget {
  const _FullDatesWidget({
    Key? key,
    required this.dates,
    required this.onDateEditTap,
  }) : super(key: key);

  final List<Map<String, DateTime?>> dates;
  final Function(int index) onDateEditTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: dates.length,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Column(
          children: [
            Container(
              padding: EdgeInsetsDirectional.only(
                start: StyleConsts.mediumMargin,
                end: StyleConsts.mediumMargin,
                top: index == 0 ? 0 : StyleConsts.padding,
                bottom: index == dates.length - 1 ? 0 : StyleConsts.padding,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Container(
                    child:
                        dates[index]['from']!.month == dates[index]['to']!.month
                            ? Row(
                                children: <Widget>[
                                  Text(
                                    '${dates[index]['from']!.day}',
                                    style: TextStyles.textSmallBold,
                                  ),
                                  Text(
                                    ' ${locale!.to} ',
                                    style: TextStyles.textSmall.copyWith(
                                      color: AppColors.textSubtitleColor,
                                    ),
                                  ),
                                  Text(
                                    '${dates[index]['to']!.day} ${TimeUtil.getMonthName(locale, dates[index]['to']!.month)}',
                                    style: TextStyles.textSmallBold,
                                  ),
                                ],
                              )
                            : Row(
                                children: <Widget>[
                                  Text(
                                    '${dates[index]['from']!.day} ${TimeUtil.getMonthName(locale!, dates[index]['from']!.month)}',
                                    style: TextStyles.textSmallBold,
                                  ),
                                  Text(
                                    ' ${locale.to} ',
                                    style: TextStyles.textSmall.copyWith(
                                        color: AppColors.textSubtitleColor),
                                  ),
                                  Text(
                                    '${dates[index]['to']!.day} ${TimeUtil.getMonthName(locale, dates[index]['to']!.month)}',
                                    style: TextStyles.textSmallBold,
                                  ),
                                ],
                              ),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onDateEditTap(index),
                    child: Text(
                      locale.edit,
                      style: TextStyles.textSmall.copyWith(
                        color: AppColors.accentColor,
                      ),
                    ),
                  )
                ],
              ),
            ),
            if (index != dates.length - 1) const CustomDivider()
          ],
        );
      },
    );
  }
}

class _EmptyDateWidget extends StatelessWidget {
  const _EmptyDateWidget({
    Key? key,
    required this.onEmptyDateWidgetTap,
  }) : super(key: key);

  final VoidCallback onEmptyDateWidgetTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onEmptyDateWidgetTap,
      child: Container(
        margin: const EdgeInsetsDirectional.only(
          start: StyleConsts.mediumMargin,
          end: StyleConsts.mediumMargin,
        ),
        width: double.infinity,
        child: Column(
          children: <Widget>[
            Container(
              height: 32,
              width: 32,
              margin: const EdgeInsetsDirectional.only(
                bottom: StyleConsts.padding,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColors.inputBGColor,
                border: Border.all(
                  color: AppColors.borderColor2,
                ),
              ),
              child: const Icon(
                Icons.add,
                color: AppColors.textSubtitleColor,
                size: 20,
              ),
            ),
            Text(
              AppLocalizations.of(context)!.selectDateDetail,
              textAlign: TextAlign.center,
              style: TextStyles.textSmall.copyWith(
                color: AppColors.textSubtitleColor,
              ),
            )
          ],
        ),
      ),
    );
  }
}
