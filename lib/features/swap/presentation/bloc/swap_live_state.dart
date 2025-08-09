part of 'swap_live_bloc.dart';

abstract class SwapLiveState extends Equatable {
  const SwapLiveState();

  @override
  List<Object> get props => [];
}

class SwapLiveInitial extends SwapLiveState {}

class SwapLiveLoading extends SwapLiveState {}

class SwapLiveNextLoading extends SwapLiveState {}

class SwapLiveLoaded extends SwapLiveState {
  final List<SwapRequest> swapLive;

  const SwapLiveLoaded({
    required this.swapLive,
  });

  @override
  List<Object> get props => [swapLive];
}

class SwapLiveError extends SwapLiveState {
  final Failure failure;

  const SwapLiveError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
