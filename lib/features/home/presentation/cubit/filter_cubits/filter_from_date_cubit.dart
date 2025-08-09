import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'filter_from_date_state.dart';

class FilterFromDateCubit extends Cubit<FilterFromDateState> {
  FilterFromDateCubit() : super(FilterFromDateInitial());

  DateTime? _from;

  void pickFrom(BuildContext context, DateTime? from, DateTime? to) {
    if (_from == null) {
      _from = from;
      emit(FilterFromDateInitial());
      emit(FilterFromDateLoaded(_from));
    } else {
      if (to == null) {
        _from = from;
        emit(FilterFromDateInitial());
        emit(FilterFromDateLoaded(_from));
      } else {
        if (to.isBefore(from!)) {
          emit(FilterFromDateInitial());
          emit(const FilterFromDateError(
              FilterPickDateError.cannotBeMoreThanTo));
        } else {
          _from = from;
          emit(FilterFromDateInitial());
          emit(FilterFromDateLoaded(_from));
        }
      }
    }
  }

  DateTime? getFromDate() {
    return _from;
  }

  void resetFromDate() {
    _from = null;
    emit(FilterFromDateReset());
  }
}

enum FilterPickDateError {
  cannotBeMoreThanTo,
  cannotBeLessThanBefore,
}
