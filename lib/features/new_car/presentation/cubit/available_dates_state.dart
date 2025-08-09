part of 'available_dates_cubit.dart';

abstract class AvailableDatesState extends Equatable {
  const AvailableDatesState();

  @override
  List<Object> get props => [];
}

class AvailableDatesInitial extends AvailableDatesState {}

class AvailableDatesLoaded extends AvailableDatesState {
  final List<Map<String, DateTime?>> dates;

  const AvailableDatesLoaded(this.dates);

  @override
  List<Object> get props => [dates];
}
class AvailableDatesError extends AvailableDatesState {
  final PickDateError pickDateError;

  const AvailableDatesError(this.pickDateError);

  @override
  List<Object> get props => [pickDateError];
}
