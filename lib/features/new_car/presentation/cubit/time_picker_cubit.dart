import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'available_dates_cubit.dart';

part 'time_picker_state.dart';

class TimePickerCubit extends Cubit<int> {
  TimePickerCubit() : super(0);

  void setSelectedItem(int index) {
    emit(index);
  }
}
