part of 'withdraw_operation_bloc.dart';

abstract class WithdrawOperationEvent extends Equatable {
  const WithdrawOperationEvent();

  @override
  List<Object?> get props => [];
}

class PostAddWithdrawEvent extends WithdrawOperationEvent {
  final String userId;
  final String creditCardId;
  final int amount;

  const PostAddWithdrawEvent(
    this.userId,
    this.creditCardId,
    this.amount,
  );

  @override
  List<Object> get props => [
        userId,
        creditCardId,
        amount,
      ];
}

class DeleteWithdrawEvent extends WithdrawOperationEvent {
  final String? withdrawId;

  const DeleteWithdrawEvent(
    this.withdrawId,
  );

  @override
  List<Object?> get props => [
        withdrawId,
      ];
}
