part of 'swap_operation_bloc.dart';

abstract class SwapOperationState extends Equatable {
  const SwapOperationState();

  @override
  List<Object?> get props => [];
}

class SwapOperationInitial extends SwapOperationState {}

class SwapOperationLoading extends SwapOperationState {}

class ConfirmSwapOperationLoaded extends SwapOperationState {
  final bool isAccepted;
  final String? userName;

  const ConfirmSwapOperationLoaded({
    required this.isAccepted,
    required this.userName,
  });

  @override
  List<Object> get props => [isAccepted];
}

class CancelSwapOperationLoaded extends SwapOperationState {
  final String? username;

  const CancelSwapOperationLoaded({required this.username});

  @override
  List<Object?> get props => [username];
}

class SwapOperationError extends SwapOperationState {
  final Failure failure;

  const SwapOperationError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
