import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'filter_from_date_cubit.dart';

part 'filter_to_date_state.dart';

class FilterToDateCubit extends Cubit<FilterToDateState> {
  FilterToDateCubit() : super(FilterToDateInitial());

  DateTime? _to;

  void pickTo(BuildContext context, DateTime? to, DateTime? from) {
    if (from == null) {
      _to = to;
      emit(FilterToDateInitial());
      emit(FilterToDateLoaded(_to));
    } else {
      if (from.isAfter(to!)) {
        emit(FilterToDateInitial());
        emit(const FilterToDateError(
            FilterPickDateError.cannotBeLessThanBefore));
      } else {
        _to = to;
        emit(FilterToDateInitial());
        emit(FilterToDateLoaded(_to));
      }
    }
  }

  DateTime? getToDate() {
    return _to;
  }

  void resetToDate() {
    _to = null;
    emit(FilterToDateReset());
  }
}
