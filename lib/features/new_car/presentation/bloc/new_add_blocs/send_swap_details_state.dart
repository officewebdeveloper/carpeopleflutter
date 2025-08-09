part of 'send_swap_details_bloc.dart';

abstract class SendSwapDetailsState extends Equatable {
  const SendSwapDetailsState();

  @override
  List<Object> get props => [];
}

class SendSwapDetailsInitial extends SendSwapDetailsState {}

class SendSwapDetailsLoading extends SendSwapDetailsState {}

class SendSwapDetailsLoaded extends SendSwapDetailsState {
  final StepCheck stepCheck;

  const SendSwapDetailsLoaded({required this.stepCheck});

  @override
  List<Object> get props => [stepCheck];
}

class SendSwapDetailsError extends SendSwapDetailsState {
  final Failure failure;

  const SendSwapDetailsError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
