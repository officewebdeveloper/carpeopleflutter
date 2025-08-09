import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_util.dart';
import '../../../new_car/presentation/cubit/date_select_radio_cubit.dart';

part 'swap_req_date_state.dart';

class SwapReqDateCubit extends Cubit<SwapReqDateState> {
  SwapReqDateCubit() : super(SwapReqDateInitial());

  DateTime? _dateTime;
  bool isInsideSpan = false;
  int _fromIndex = 0;

  void refresh() {
    emit(SwapReqDateInitial());
  }

  bool pickFrom(
    DateTime? selectedDate,
    List<Map<String, DateTime?>> availableDates,
    bool isFlexible,
    DateSelectType dateSelectType,
  ) {
    try {
      final DateTime dateFrom = DateTime(
        availableDates.first['from']!.year,
        availableDates.first['from']!.month,
        availableDates.first['from']!.day,
      );
      final DateTime dateTo = DateTime(
        availableDates.last['to']!.year,
        availableDates.last['to']!.month,
        availableDates.last['to']!.day,
        9,
      );

      if (isFlexible &&
          (dateSelectType == DateSelectType.allDays ||
              dateSelectType == DateSelectType.allWeekends)) {
        _dateTime = selectedDate;
        return true;
      }

      if (!isFlexible &&
          (selectedDate!.isBefore(dateFrom) || selectedDate.isAfter(dateTo))) {
        return false;
      } else {
        isInsideSpan = false;
        if (isFlexible) {
          _dateTime = selectedDate;
          return true;
        } else {
          for (var i = 0; i < availableDates.length; i++) {
            final DateTime dateElementFrom = DateTime(
              availableDates[i]['from']!.year,
              availableDates[i]['from']!.month,
              availableDates[i]['from']!.day - 1,
            );
            final DateTime dateElementTo = DateTime(
              availableDates[i]['to']!.year,
              availableDates[i]['to']!.month,
              availableDates[i]['to']!.day + 1,
            );
            if (selectedDate!.isAfter(dateElementFrom) &&
                selectedDate.isBefore(dateElementTo)) {
              isInsideSpan = true;
              _fromIndex = i;
              break;
            }
          }

          if (isInsideSpan) {
            _dateTime = selectedDate;
            return true;
          } else {
            return false;
          }
        }
      }
    } catch (e, s) {
      AppUtil.showToast("ERROR: ${e.toString()}");
      AppUtil.captureException(e, stackTrace: s);
      return false;
    }
  }

  void pickTo(
    DateTime selectedDate,
    List<Map<String, DateTime?>> availableDates,
    bool isFlexible,
    DateSelectType dateSelectType,
  ) {
    try {
      final DateTime dateTo = DateTime(
        availableDates.last['to']!.year,
        availableDates.last['to']!.month,
        availableDates.last['to']!.day,
      );

      final DateTime fromSelectedSpan = DateTime(
        availableDates[_fromIndex]['to']!.year,
        availableDates[_fromIndex]['to']!.month,
        availableDates[_fromIndex]['to']!.day,
      );

      final DateTime selectedFrom = TimeUtil.zeroDateHours(_dateTime!);

      final DateTime selectedTo = DateTime(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
      );

      if (selectedTo.isBefore(selectedFrom) ||
          DateUtils.isSameDay(
            selectedFrom,
            selectedTo,
          )) {
        // print('error 21');
        emit(SwapReqDateInitial());
        emit(const SwapReqDateError(
            SwapReqDateTimeError.toDateShouldBeAtLeast1DayAfterFrom));
      } else {
        if (selectedTo.isAfter(dateTo)) {
          // print('error 22');
          emit(SwapReqDateInitial());
          emit(const SwapReqDateError(
              SwapReqDateTimeError.toDateCannotBeAfterLastDate));
        } else {
          if (isFlexible &&
              (dateSelectType == DateSelectType.allDays ||
                  dateSelectType == DateSelectType.allWeekends)) {
            emit(SwapReqDateInitial());
            emit(SwapReqDatesLoaded({
              'from': selectedFrom,
              'to': selectedTo,
            }));
            return;
          }
          if (isFlexible) {
            emit(SwapReqDateInitial());
            emit(SwapReqDatesLoaded({
              'from': selectedFrom,
              'to': selectedTo,
            }));
          } else {
            if (selectedTo.isAfter(fromSelectedSpan)) {
              // print('error 23');
              emit(SwapReqDateInitial());
              emit(const SwapReqDateError(
                  SwapReqDateTimeError.dateIsNotInSelectedSpan));
            } else {
              emit(SwapReqDateInitial());
              emit(SwapReqDatesLoaded({
                'from': selectedFrom,
                'to': selectedTo,
              }));
            }
          }
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void pickFromAndTo(
    DateTime? from,
    DateTime? to,
    List<DateTime> unSelectableDates,
    List<Map<String, DateTime?>>? availableDates,
    bool? isFlexible,
    DateSelectType dateSelectType,
  ) {
    try {
      bool isInDates = false;
      for (DateTime uDate in unSelectableDates) {
        if (uDate.isAfter(from!) && uDate.isBefore(to!)) {
          isInDates = true;
          break;
        }
      }
      if (!isInDates) {
        if (pickFrom(from, availableDates!, isFlexible!, dateSelectType)) {
          //print('1 error');
          pickTo(to!, availableDates, isFlexible, dateSelectType);
        } else {
          // print('2 error');
          emit(SwapReqDateInitial());
          emit(const SwapReqDateError(
              SwapReqDateTimeError.dateIsNotInsideSelectedDates));
        }
      } else {
        // print('3 error');
        emit(SwapReqDateInitial());
        emit(const SwapReqDateError(
            SwapReqDateTimeError.dateIsNotInsideSelectedDates));
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}

enum SwapReqDateTimeError {
  dateShouldBeInsideSpanOfSelectedDates,
  dateIsNotInsideSelectedDates,
  toDateShouldBeAtLeast1DayAfterFrom,
  toDateCannotBeAfterLastDate,
  dateIsNotInSelectedSpan,
}
