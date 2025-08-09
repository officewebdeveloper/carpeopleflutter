part of 'swap_dates_bloc.dart';

abstract class SwapDatesState extends Equatable {
  const SwapDatesState();

  @override
  List<Object> get props => [];
}

class SwapDatesInitial extends SwapDatesState {}

class SwapDatesLoading extends SwapDatesState {}

class SwapDatesLoaded extends SwapDatesState {
  final SwapDates swapDates;

  const SwapDatesLoaded({
    required this.swapDates,
  });

  @override
  List<Object> get props => [
        swapDates,
      ];
}

class SwapDatesError extends SwapDatesState {
  final Failure failure;

  const SwapDatesError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
