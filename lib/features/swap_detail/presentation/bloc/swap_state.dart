part of 'swap_bloc.dart';

abstract class SwapState extends Equatable {
  const SwapState();

  @override
  List<Object> get props => [];
}

class SwapInitial extends SwapState {}

class SwapLoading extends SwapState {}

class SwapLoaded extends SwapState {
  final SwapRequest swap;

  const SwapLoaded({
    required this.swap,
  });

  @override
  List<Object> get props => [
        swap,
      ];
}

class SwapError extends SwapState {
  final Failure failure;

  const SwapError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
