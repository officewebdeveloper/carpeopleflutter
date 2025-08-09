part of 'time_picker_cubit.dart';

abstract class TimePickerState extends Equatable {
  const TimePickerState();

  @override
  List<Object> get props => [];
}

class TimePickerInitial extends TimePickerState {}

class TimePickerDeleted extends TimePickerState {}

class TimePickerLoaded extends TimePickerState {
  final List<Map<String, DateTime>> times;

  const TimePickerLoaded(this.times);

  @override
  List<Object> get props => [times];
}

class TimePickerError extends TimePickerState {
  final PickDateError pickDateError;

  const TimePickerError(this.pickDateError);

  @override
  List<Object> get props => [pickDateError];
}
