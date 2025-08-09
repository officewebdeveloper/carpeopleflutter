part of 'send_swap_request_bloc.dart';

abstract class SendSwapRequestState extends Equatable {
  const SendSwapRequestState();

  @override
  List<Object> get props => [];
}

class SendSwapRequestInitial extends SendSwapRequestState {}

class SendSwapRequestLoading extends SendSwapRequestState {}

class SendSwapRequestLoaded extends SendSwapRequestState {
  final SwapRequest swapRequest;

  const SendSwapRequestLoaded({
    required this.swapRequest,
  });

  @override
  List<Object> get props => [swapRequest];
}

class CalcSwapRequestLoaded extends SendSwapRequestState {
  final CalcSwap calcSwap;

  const CalcSwapRequestLoaded({
    required this.calcSwap,
  });

  @override
  List<Object> get props => [calcSwap];
}

class SendSwapRequestError extends SendSwapRequestState {
  final Failure failure;

  const SendSwapRequestError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}

class CalcSwapRequestError extends SendSwapRequestState {
  final Failure failure;

  const CalcSwapRequestError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}

class UpdateCarConditionLoaded extends SendSwapRequestState {
  final CarAd carAd;

  const UpdateCarConditionLoaded({
    required this.carAd,
  });

  @override
  List<Object> get props => [carAd];
}

class UpdateCarConditionError extends SendSwapRequestState {
  final Failure failure;

  const UpdateCarConditionError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
