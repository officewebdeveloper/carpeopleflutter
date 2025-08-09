import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_bottom_sheet.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../new_car/presentation/cubit/date_select_radio_cubit.dart';
import '../../domain/entities/swap_dates.dart';
import '../cubit/swap_req_date_cubit.dart';

class SwapRequestDatePickerBottomSheet extends StatefulWidget {
  final DateSelectType? dateSelectType;
  final String title;
  final List<Map<String, DateTime?>>? dates;
  final bool? isFlexible;
  final SwapDates? swapDates;
  final FromTo? lastSelectedDate;

  const SwapRequestDatePickerBottomSheet({
    Key? key,
    required this.dateSelectType,
    required this.title,
    required this.dates,
    required this.isFlexible,
    required this.swapDates,
    required this.lastSelectedDate,
  }) : super(key: key);
  @override
  State<SwapRequestDatePickerBottomSheet> createState() =>
      _SwapRequestDatePickerBottomSheetState();
}

class _SwapRequestDatePickerBottomSheetState
    extends State<SwapRequestDatePickerBottomSheet> {
  DateRangePickerController? _controller;
  late List<DateTime> _availableDates;
  List<DateTime>? _senderBusyDates = [];
  List<DateTime>? _receiverBusyDates = [];
  AppLocalizations? locale;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context)!;
    return BlocListener<SwapReqDateCubit, SwapReqDateState>(
      listener: swapReqDateStateHandler,
      child: CustomBottomSheet(
        children: [
          Row(
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Text(
                widget.title,
                style: TextStyles.textTitleMediumBold,
              ),
            ],
          ),
          const SizedBox(height: StyleConsts.padding),
          SfDateRangePicker(
            navigationDirection: DateRangePickerNavigationDirection.vertical,
            navigationMode: DateRangePickerNavigationMode.snap,
            selectionMode: DateRangePickerSelectionMode.range,
            monthViewSettings: const DateRangePickerMonthViewSettings(
              firstDayOfWeek: 1,
            ),
            minDate: DateTime.now(),
            maxDate: widget.dateSelectType != DateSelectType.otherDates
                ? widget.dates![widget.dates!.length - 1]['to']!
                        .isBefore(DateTime.now())
                    ? null
                    : widget.dates![widget.dates!.length - 1]['to']
                : null,
            initialSelectedRange: widget.lastSelectedDate != null
                ? PickerDateRange(
                    widget.lastSelectedDate!.from,
                    widget.lastSelectedDate!.to,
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
            selectableDayPredicate: selectableDateHandler,
          ),
          Container(
            margin: const EdgeInsets.all(
              StyleConsts.padding,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  child: CustomButton(
                    onTap: onCancelTap,
                    title: locale!.cancel,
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
                    onTap: onSelectTap,
                    title: locale!.select,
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

  bool selectableDateHandler(DateTime date) {
    final isWeekend =
        date.weekday == 5 || date.weekday == 6 || date.weekday == 7;
    try {
      if (_senderBusyDates != null && _senderBusyDates!.isNotEmpty) {
        for (DateTime busyDate in _senderBusyDates!) {
          if (busyDate.year == date.year &&
              busyDate.month == date.month &&
              busyDate.day == date.day) {
            return false;
          }
        }
      }

      if (_receiverBusyDates != null && _receiverBusyDates!.isNotEmpty) {
        for (DateTime busyDate in _receiverBusyDates!) {
          if (busyDate.year == date.year &&
              busyDate.month == date.month &&
              busyDate.day == date.day) {
            return false;
          }
        }
      }

      if (widget.dateSelectType == DateSelectType.allDays ||
          widget.isFlexible!) {
        //print('is flexible');
        return true;
      } else if (widget.dateSelectType == DateSelectType.allWeekends) {
        if (isWeekend) {
          return true;
        } else {
          return false;
        }
      } else {
        var result = false;
        for (DateTime aDate in _availableDates) {
          if (aDate.year == date.year &&
              aDate.month == date.month &&
              aDate.day == date.day) {
            //print('contains');
            result = true;
          }
        }
        //print('does not contain');
        return result;
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      return false;
    }
  }

  void onCancelTap() {
    Navigator.of(context).pop();
  }

  void onSelectTap() {
    try {
      if (_controller!.selectedRange != null) {
        if (_controller!.selectedRange!.startDate == null ||
            _controller!.selectedRange!.endDate == null) {
          AppUtil.showToast(
            locale!.pleaseSelectARangeOfDate,
          );
        } else {
          context.read<SwapReqDateCubit>().pickFromAndTo(
                _controller!.selectedRange!.startDate,
                _controller!.selectedRange!.endDate,
                [
                  ..._receiverBusyDates!,
                  ..._senderBusyDates!,
                ],
                widget.dates,
                widget.isFlexible,
                widget.dateSelectType ?? DateSelectType.allDays,
              );
        }
      } else {
        AppUtil.showToast(
          locale!.pleaseSelectARangeOfDate,
        );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void _initComponent() {
    _controller = DateRangePickerController();
    if (widget.swapDates!.senderAdBusyDates!.isNotEmpty) {
      _senderBusyDates =
          TimeUtil.getBusyDates(widget.swapDates!.senderAdBusyDates!);
    }

    if (widget.swapDates!.receiverAdBusyDates!.isNotEmpty) {
      _receiverBusyDates =
          TimeUtil.getBusyDates(widget.swapDates!.receiverAdBusyDates!);
    }

    if (!widget.isFlexible!) {
      if (widget.dateSelectType == DateSelectType.otherDates) {
        _availableDates = TimeUtil.getAllAvailableDates(widget.dates!);
      } else {
        _availableDates = [];
      }
    } else {
      _availableDates = [];
    }
  }

  String _errorMessage(
      SwapReqDateTimeError filterPickDateError, AppLocalizations locale) {
    switch (filterPickDateError) {
      case SwapReqDateTimeError.dateShouldBeInsideSpanOfSelectedDates:
        return locale.dateIsOutsideTheSpanOfAvailableDates;
      case SwapReqDateTimeError.dateIsNotInsideSelectedDates:
        return locale.dateIsNotInTheSpanOfAvailableDates;
      case SwapReqDateTimeError.toDateShouldBeAtLeast1DayAfterFrom:
        return locale.datesShouldBeAtLeast1DayApart;
      case SwapReqDateTimeError.toDateCannotBeAfterLastDate:
        return locale.dateCannotBeLessThanSpecifiedDate;
      case SwapReqDateTimeError.dateIsNotInSelectedSpan:
        return locale.dateIsNotInSelectedSpan;
      default:
        return '';
    }
  }

  void swapReqDateStateHandler(BuildContext context, SwapReqDateState state) {
    if (state is SwapReqDateError) {
      AppUtil.showToast(
        _errorMessage(state.pickDateError, locale!),
      );
    }

    if (state is SwapReqDatesLoaded) {
      Navigator.of(context).pop();
    }
  }
}
