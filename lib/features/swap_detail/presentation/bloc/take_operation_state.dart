part of 'take_operation_bloc.dart';

abstract class TakeOperationState extends Equatable {
  const TakeOperationState();

  @override
  List<Object?> get props => [];
}

class TakeOperationInitial extends TakeOperationState {}

class TakeOperationLoading extends TakeOperationState {}

class TakeLoaded extends TakeOperationState {
  final String result;

  const TakeLoaded({
    required this.result,
  });

  @override
  List<Object> get props => [
        result,
      ];
}

class TakeBackLoaded extends TakeOperationState {
  final SwapRequest? swap;
  final String result;

  const TakeBackLoaded({required this.swap, required this.result});

  @override
  List<Object?> get props => [swap, result];
}

class TakeOperationError extends TakeOperationState {
  final Failure failure;

  const TakeOperationError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
