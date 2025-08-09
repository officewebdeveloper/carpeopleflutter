import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/app_util.dart';

part 'available_dates_state.dart';

class AvailableDatesCubit extends Cubit<AvailableDatesState> {
  AvailableDatesCubit() : super(AvailableDatesInitial());
  final List<Map<String, DateTime?>> _dates = [];
  DateTime? _from;
  DateTime? _to;

  void pickFrom(DateTime? from) {
    try {
      if (_dates.isEmpty) {
        if (from!.isBefore(DateTime.now().subtract(const Duration(days: 1)))) {
          emit(AvailableDatesInitial());
          emit(const AvailableDatesError(PickDateError.cannotBeLessThanNow));
        } else {
          _from = from;
          //goToSecondTab(context);
        }
      } else {
        if (from!.isBefore(DateTime.now().subtract(const Duration(days: 1)))) {
          emit(AvailableDatesInitial());
          emit(const AvailableDatesError(PickDateError.cannotBeLessThanNow));
        } else {
          final lastIndex = _dates.length - 1;
          if (from.isBefore(
              _dates[lastIndex]['to']!.add(const Duration(days: 1)))) {
            emit(AvailableDatesInitial());
            emit(const AvailableDatesError(PickDateError.cannotBeLessThanTo));
          } else {
            _from = from;
            //goToSecondTab(context);
          }
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void pickTo(DateTime? to) {
    try {
      if (_dates.isEmpty) {
        if (to!.isBefore(_from!)) {
          emit(AvailableDatesInitial());
          emit(const AvailableDatesError(PickDateError.cannotBeLessThanFrom));
        } else {
          _to = to;
          _dates.add({
            'from': _from,
            'to': _to,
          });
          emit(AvailableDatesInitial());
          emit(AvailableDatesLoaded(_dates));
        }
      } else {
        if (to!.isBefore(_from!)) {
          emit(AvailableDatesInitial());
          emit(const AvailableDatesError(PickDateError.cannotBeLessThanFrom));
        } else {
          _to = to;
          _dates.add({
            'from': _from,
            'to': _to,
          });
          emit(AvailableDatesInitial());
          emit(AvailableDatesLoaded(_dates));
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void pickFromAndTo(DateTime? from, DateTime? to) {
    pickFrom(from);
    pickTo(to);
  }

  void editFrom(DateTime? from, int? index) {
    try {
      if (_dates.length == 1) {
        if (from!.isBefore(DateTime.now().subtract(const Duration(days: 1)))) {
          emit(AvailableDatesInitial());
          emit(const AvailableDatesError(PickDateError.cannotBeLessThanNow));
        } else {
          _from = from;
          //goToSecondTab(context);
        }
      } else {
        if (index == 0) {
          if (from!
              .isBefore(DateTime.now().subtract(const Duration(days: 1)))) {
            emit(AvailableDatesInitial());
            emit(const AvailableDatesError(PickDateError.cannotBeLessThanNow));
          } else {
            if (from.isBefore(_dates[_dates.length - 1]['to']!
                .subtract(const Duration(days: 31)))) {
              emit(AvailableDatesInitial());
              emit(const AvailableDatesError(
                  PickDateError.cannotBeLessThanThirtyFromLastDate));
            } else {
              if (from.isAfter(_dates[1]['from']!)) {
                emit(AvailableDatesInitial());
                emit(const AvailableDatesError(
                    PickDateError.cannotBeMoreThanNextFrom));
              } else {
                _from = from;
                //goToSecondTab(context);
              }
            }
          }
        } else {
          if (index == _dates.length - 1) {
            if (from!.isBefore(
                _dates[index! - 1]['to']!.add(const Duration(days: 1)))) {
              emit(AvailableDatesInitial());
              emit(const AvailableDatesError(
                  PickDateError.cannotBeLessThanLastTo));
            } else {
              _from = from;
              //goToSecondTab(context);
            }
          } else {
            if (from!.isBefore(
                _dates[index! - 1]['to']!.add(const Duration(days: 1)))) {
              emit(AvailableDatesInitial());
              emit(const AvailableDatesError(
                  PickDateError.cannotBeLessThanLastTo));
            } else {
              if (from.isAfter(_dates[index + 1]['from']!)) {
                emit(AvailableDatesInitial());
                emit(const AvailableDatesError(
                    PickDateError.cannotBeMoreThanNextFrom));
              } else {
                _from = from;
                //goToSecondTab(context);
              }
            }
          }
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void editTo(DateTime? to, int? index) {
    try {
      if (_dates.length == 1) {
        if (to!.isAfter(_from!.add(const Duration(days: 31)))) {
          emit(AvailableDatesInitial());
          emit(const AvailableDatesError(PickDateError.cannotBeLessThanFrom));
        } else {
          if (to.isBefore(_from!)) {
            emit(AvailableDatesInitial());
            emit(const AvailableDatesError(PickDateError.cannotBeLessThanFrom));
          } else {
            _to = to;
            _dates.removeAt(index!);
            _dates.insert(index, {'from': _from, 'to': _to});
            emit(AvailableDatesInitial());
            emit(AvailableDatesLoaded(_dates));
          }
        }
      } else {
        if (index == 0) {
          if (to!.isBefore(_from!)) {
            emit(AvailableDatesInitial());
            emit(const AvailableDatesError(PickDateError.cannotBeLessThanFrom));
          } else {
            if (to.isAfter(_dates[1]['from']!)) {
              emit(AvailableDatesInitial());
              emit(const AvailableDatesError(
                  PickDateError.cannotBeMoreThanNextFrom));
            } else {
              _to = to;
              _dates.removeAt(index!);
              _dates.insert(index, {'from': _from, 'to': _to});
              emit(AvailableDatesInitial());
              emit(AvailableDatesLoaded(_dates));
            }
          }
        } else {
          if (to!.isBefore(_from!)) {
            emit(AvailableDatesInitial());
            emit(const AvailableDatesError(PickDateError.cannotBeLessThanFrom));
          } else {
            if (index == _dates.length - 1) {
              _to = to;
              _dates.removeAt(index!);
              _dates.insert(index, {'from': _from, 'to': _to});
              emit(AvailableDatesInitial());
              emit(AvailableDatesLoaded(_dates));
            } else {
              if (to.isAfter(_dates[index! + 1]['from']!)) {
                emit(AvailableDatesInitial());
                emit(const AvailableDatesError(
                    PickDateError.cannotBeMoreThanNextFrom));
              } else {
                _to = to;
                _dates.removeAt(index);
                _dates.insert(index, {'from': _from, 'to': _to});
                emit(AvailableDatesInitial());
                emit(AvailableDatesLoaded(_dates));
              }
            }
          }
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void editFromAndTo(int? index, DateTime? from, DateTime? to) {
    editFrom(from, index);
    editTo(to, index);
  }

  void deleteDate(int index) {
    try {
      _dates.removeAt(index);
      emit(AvailableDatesInitial());
      emit(AvailableDatesLoaded(_dates));
    } catch (e) {
      AppUtil.captureException(e);
    }
  }

  void getLastDates() {
    emit(AvailableDatesLoaded(_dates));
  }

  void setAllDates(List<Map<String, DateTime?>> dates) {
    try {
      if (dates.isNotEmpty) {
        _dates.addAll(dates);
      }
      emit(AvailableDatesInitial());
      emit(AvailableDatesLoaded(_dates));
    } catch (e) {
      AppUtil.captureException(e);
    }
  }

  void clearDatesList() {
    try {
      if (_dates.isNotEmpty) {
        _dates.clear();
      }
      emit(AvailableDatesInitial());
      emit(AvailableDatesLoaded(_dates));
    } catch (e) {
      AppUtil.captureException(e);
    }
  }

  List<Map<String, DateTime?>> getDatesList() {
    return _dates;
  }
}

enum PickDateError {
  cannotBeLessThanNow,
  cannotBeLessThanFrom,
  cannotBeLessThanTo,
  cannotBeMoreThanThirty,
  cannotBeMoreThanNextFrom,
  cannotBeLessThanLastTo,
  cannotBeLessThanThirtyFromLastDate,
  shouldBeInSpanOfSelectedDate,
  timeCannotBeTheSame,
}
