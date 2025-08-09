part of 'withdraws_bloc.dart';

abstract class WithdrawsState extends Equatable {
  const WithdrawsState();

  @override
  List<Object> get props => [];
}

class WithdrawsInitial extends WithdrawsState {}

class WithdrawsLoading extends WithdrawsState {}

class WithdrawsNextLoading extends WithdrawsState {}

class WithdrawsLoaded extends WithdrawsState {
  final List<Withdraw> withdraws;

  const WithdrawsLoaded({required this.withdraws});

  @override
  List<Object> get props => [withdraws];
}

class WithdrawsError extends WithdrawsState {
  final Failure failure;

  const WithdrawsError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
