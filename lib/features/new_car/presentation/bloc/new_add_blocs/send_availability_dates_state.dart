part of 'send_availability_dates_bloc.dart';

abstract class SendAvailabilityDatesState extends Equatable {
  const SendAvailabilityDatesState();

  @override
  List<Object> get props => [];
}

class SendAvailabilityDatesInitial extends SendAvailabilityDatesState {}

class SendAvailabilityDatesLoading extends SendAvailabilityDatesState {}

class SendAvailabilityDatesLoaded extends SendAvailabilityDatesState {
  final StepCheck stepCheck;

  const SendAvailabilityDatesLoaded({required this.stepCheck});

  @override
  List<Object> get props => [stepCheck];
}

class SendAvailabilityDatesError extends SendAvailabilityDatesState {
  final Failure failure;

  const SendAvailabilityDatesError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
