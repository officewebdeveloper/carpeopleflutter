part of 'withdraw_operation_bloc.dart';

abstract class WithdrawOperationState extends Equatable {
  const WithdrawOperationState();

  @override
  List<Object> get props => [];
}

class WithdrawOperationInitial extends WithdrawOperationState {}

class WithdrawOperationLoading extends WithdrawOperationState {}

class CreateWithdrawLoaded extends WithdrawOperationState {
  final String result;

  const CreateWithdrawLoaded({required this.result});

  @override
  List<Object> get props => [result];
}

class DeleteWithdrawLoaded extends WithdrawOperationState {
  final String result;

  const DeleteWithdrawLoaded({required this.result});

  @override
  List<Object> get props => [result];
}

class CreateWithdrawError extends WithdrawOperationState {
  final Failure failure;

  const CreateWithdrawError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}

class DeleteWithdrawError extends WithdrawOperationState {
  final Failure failure;

  const DeleteWithdrawError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
