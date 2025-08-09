part of 'card_operation_bloc.dart';

abstract class CardOperationState extends Equatable {
  const CardOperationState();

  @override
  List<Object?> get props => [];
}

class CardOperationInitial extends CardOperationState {}

class CardOperationLoading extends CardOperationState {}

class CardOperationLoaded extends CardOperationState {
  final String? result;

  const CardOperationLoaded({required this.result});

  @override
  List<Object?> get props => [result];
}

class CardOperationError extends CardOperationState {
  final Failure failure;

  const CardOperationError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
