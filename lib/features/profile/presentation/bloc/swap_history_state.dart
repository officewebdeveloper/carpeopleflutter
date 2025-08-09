part of 'swap_history_bloc.dart';

abstract class SwapHistoryState extends Equatable {
  const SwapHistoryState();

  @override
  List<Object?> get props => [];
}

class SwapHistoryInitial extends SwapHistoryState {}

class SwapHistoryLoading extends SwapHistoryState {}

class SwapHistoryNextLoading extends SwapHistoryState {}

class SwapHistoryLoaded extends SwapHistoryState {
  final List<SwapRequest>? swapHistories;
  final List<Comment> userRates;

  const SwapHistoryLoaded({
    required this.swapHistories,
    required this.userRates,
  });

  @override
  List<Object?> get props => [
        swapHistories,
        userRates,
      ];
}

class SwapHistoryError extends SwapHistoryState {
  final Failure failure;

  const SwapHistoryError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
