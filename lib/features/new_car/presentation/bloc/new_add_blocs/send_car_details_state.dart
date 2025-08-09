part of 'send_car_details_bloc.dart';

abstract class SendCarDetailsState extends Equatable {
  const SendCarDetailsState();

  @override
  List<Object> get props => [];
}

class SendCarDetailsInitial extends SendCarDetailsState {}

class SendCarDetailsLoading extends SendCarDetailsState {}

class SendCarDetailsLoaded extends SendCarDetailsState {
  final StepCheck stepCheck;

  const SendCarDetailsLoaded({required this.stepCheck});

  @override
  List<Object> get props => [stepCheck];
}

class SendCarDetailsError extends SendCarDetailsState {
  final Failure failure;

  const SendCarDetailsError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
