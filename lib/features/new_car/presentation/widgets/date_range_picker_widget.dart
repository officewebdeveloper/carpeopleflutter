// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_button.dart';
import '../cubit/available_dates_cubit.dart';

class DateRangePickerWidget extends StatefulWidget {
  final int? newDateType;
  final int? index;
  final DateTime? lastFrom;
  final DateTime? lastTo;
  final DateTime? minValue;
  final DateTime? maxValue;
  final Function closeDateSelect;
  final DateRangePickerController dateRangeController;

  const DateRangePickerWidget({
    Key? key,
    required this.newDateType,
    required this.closeDateSelect,
    required this.dateRangeController,
    this.index,
    this.lastFrom,
    this.lastTo,
    this.minValue,
    this.maxValue,
  }) : super(key: key);
  @override
  State<DateRangePickerWidget> createState() => _DateRangePickerWidgetState();
}

class _DateRangePickerWidgetState extends State<DateRangePickerWidget> {
  DateRangePickerController? dateRangeController;

  @override
  void initState() {
    super.initState();
    dateRangeController = widget.dateRangeController;
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return SizedBox(
      height: 365,
      child: BlocListener<AvailableDatesCubit, AvailableDatesState>(
        listener: (context, state) {
          if (state is AvailableDatesError) {
            AppUtil.showToast(
              _errorMessage(
                state.pickDateError,
                locale,
              ),
            );
          }
          if (state is AvailableDatesLoaded) {
            widget.closeDateSelect();
          }
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SfDateRangePicker(
                navigationDirection:
                    DateRangePickerNavigationDirection.horizontal,
                navigationMode: DateRangePickerNavigationMode.snap,
                selectionMode: DateRangePickerSelectionMode.range,
                monthViewSettings: const DateRangePickerMonthViewSettings(
                  firstDayOfWeek: 7,
                ),
                minDate: widget.minValue,
                maxDate: widget.maxValue,
                initialSelectedRange: PickerDateRange(
                  DateTime.now(),
                  DateTime.now().add(
                    const Duration(days: 7),
                  ),
                ),
                headerStyle: DateRangePickerHeaderStyle(
                  textAlign: TextAlign.center,
                  textStyle: TextStyles.textMediumBold.copyWith(fontSize: 15),
                ),
                enablePastDates: false,
                rangeSelectionColor: const Color(0xff0174e2).withOpacity(0.12),
                controller: dateRangeController,
                todayHighlightColor: const Color(0xff0174e2),
                endRangeSelectionColor: const Color(0xff0174e2),
                startRangeSelectionColor: const Color(0xff0174e2),
                selectableDayPredicate: (date) {
                  return true;
                },
                onCancel: () {
                  //Navigator.of(context).pop();
                  widget.closeDateSelect();
                },
                onSubmit: (value) {
                  if (value is PickerDateRange) {
                    //Navigator.of(context).pop();
                    widget.closeDateSelect();
                  }
                },
              ),
            ),
            Container(
              margin: const EdgeInsetsDirectional.only(
                top: StyleConsts.padding,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Expanded(
                    child: CustomButton(
                      onTap: () {
                        try {
                          if (dateRangeController!.selectedRange != null) {
                            if (widget.newDateType == 0) {
                              context.read<AvailableDatesCubit>().pickFromAndTo(
                                    dateRangeController!
                                        .selectedRange!.startDate,
                                    dateRangeController!.selectedRange!.endDate,
                                  );
                            } else {
                              context.read<AvailableDatesCubit>().editFromAndTo(
                                    widget.index,
                                    dateRangeController!
                                        .selectedRange!.startDate,
                                    dateRangeController!.selectedRange!.endDate,
                                  );
                            }
                          } else {
                            AppUtil.showToast(locale.pleaseSelectARangeOfDate);
                          }
                        } catch (e, s) {
                          AppUtil.captureException(e, stackTrace: s);
                        }
                      },
                      title: locale.select,
                      width: double.infinity,
                      color: AppColors.greenColor,
                      margin: const EdgeInsetsDirectional.only(
                        start: StyleConsts.padding,
                        end: StyleConsts.padding,
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  String _errorMessage(PickDateError pickDateError, AppLocalizations locale) {
    switch (pickDateError) {
      case PickDateError.cannotBeLessThanFrom:
        return locale.selectedDateCannotBeBeforeFrom;
      case PickDateError.cannotBeLessThanNow:
        return locale.selectedDateCannotBeBeforeNow;
      case PickDateError.cannotBeLessThanTo:
        return locale.selectedDateCannotBeBeforeLastSelectedDate;
      case PickDateError.cannotBeMoreThanThirty:
        return locale.dateCannotBeMoreThanSpanOf30Days;
      case PickDateError.cannotBeMoreThanNextFrom:
        return locale.selectedDateCannotBeAfterNextDate;
      case PickDateError.cannotBeLessThanLastTo:
        return locale.selectedDateCannotBeBeforeLastDateTo;
      case PickDateError.cannotBeLessThanThirtyFromLastDate:
        return locale.dateCannotBeLessThan30DaysBeforeNext;
      default:
        return '';
    }
  }
}
