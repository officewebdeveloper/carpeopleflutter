import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_bottom_sheet.dart';
import '../../../../core/widgets/custom_button.dart';
import '../cubit/available_dates_cubit.dart';

class CustomDateRangePickerBottomSheet extends StatefulWidget {
  final int newDateType;
  final int? index;
  final DateTime? lastFrom;
  final DateTime? lastTo;
  final DateTime? minValue;
  final DateTime? maxValue;

  const CustomDateRangePickerBottomSheet({
    Key? key,
    required this.newDateType,
    this.index,
    this.lastFrom,
    this.lastTo,
    this.minValue,
    this.maxValue,
  }) : super(key: key);
  @override
  State<CustomDateRangePickerBottomSheet> createState() =>
      _CustomDateRangePickerBottomSheetState();
}

class _CustomDateRangePickerBottomSheetState
    extends State<CustomDateRangePickerBottomSheet> {
  DateRangePickerController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = DateRangePickerController();
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return BlocListener<AvailableDatesCubit, AvailableDatesState>(
      listener: availableDatesStateHandler,
      child: CustomBottomSheet(
        children: [
          Row(
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Text(
                locale.selectDateRange,
                style: TextStyles.textTitleMediumBold,
              ),
            ],
          ),
          const SizedBox(height: StyleConsts.padding),
          SfDateRangePicker(
            navigationDirection: DateRangePickerNavigationDirection.horizontal,
            navigationMode: DateRangePickerNavigationMode.snap,
            selectionMode: DateRangePickerSelectionMode.range,
            monthViewSettings: const DateRangePickerMonthViewSettings(
              firstDayOfWeek: 7,
            ),
            minDate: widget.minValue,
            maxDate: widget.maxValue,
            initialSelectedRange:
                widget.lastFrom != null && widget.lastTo != null
                    ? PickerDateRange(
                        widget.lastFrom,
                        widget.lastTo,
                      )
                    : null,
            headerStyle: DateRangePickerHeaderStyle(
              textAlign: TextAlign.center,
              textStyle: TextStyles.textMediumBold.copyWith(fontSize: 15),
            ),
            enablePastDates: false,
            rangeSelectionColor: const Color(0xff0174e2).withOpacity(0.12),
            controller: _controller,
            todayHighlightColor: const Color(0xff0174e2),
            endRangeSelectionColor: const Color(0xff0174e2),
            startRangeSelectionColor: const Color(0xff0174e2),
            selectableDayPredicate: (date) {
              return true;
            },
            onCancel: () {
              Navigator.of(context).pop();
            },
            onSubmit: (value) {
              if (value is PickerDateRange) {
                Navigator.of(context).pop();
              }
            },
          ),
          Container(
            margin: const EdgeInsets.all(StyleConsts.padding),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  child: CustomButton(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    title: locale.cancel,
                    width: double.infinity,
                    margin: const EdgeInsetsDirectional.only(
                      end: StyleConsts.margin,
                    ),
                    color: AppColors.lightButtonBG,
                    textColor: AppColors.textSubtitleColor,
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    onTap: () {
                      try {
                        if (_controller!.selectedRange != null) {
                          if (widget.newDateType == 0) {
                            context.read<AvailableDatesCubit>().pickFromAndTo(
                                  _controller!.selectedRange!.startDate,
                                  _controller!.selectedRange!.endDate,
                                );
                          } else {
                            context.read<AvailableDatesCubit>().editFromAndTo(
                                  widget.index,
                                  _controller!.selectedRange!.startDate,
                                  _controller!.selectedRange!.endDate,
                                );
                          }
                        } else {
                          AppUtil.showToast(
                            locale.pleaseSelectARangeOfDate,
                          );
                        }
                      } catch (e, s) {
                        AppUtil.captureException(e, stackTrace: s);
                      }
                    },
                    title: locale.select,
                    width: double.infinity,
                    margin: const EdgeInsetsDirectional.only(
                      start: StyleConsts.margin,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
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

  void availableDatesStateHandler(
      BuildContext context, AvailableDatesState state) {
    if (state is AvailableDatesError) {
      AppUtil.showToast(
        _errorMessage(
          state.pickDateError,
          AppLocalizations.of(context)!,
        ),
      );
    }
    if (state is AvailableDatesLoaded) {
      Navigator.of(context).pop();
    }
  }
}
