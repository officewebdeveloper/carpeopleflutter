part of 'withdraws_bloc.dart';

abstract class WithdrawsEvent extends Equatable {
  const WithdrawsEvent();

  @override
  List<Object> get props => [];
}

class GetWithdrawsEvent extends WithdrawsEvent {
  final String userId;

  const GetWithdrawsEvent(
    this.userId,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}

class GetNextWithdrawsEvent extends WithdrawsEvent {
  final String userId;

  const GetNextWithdrawsEvent(
    this.userId,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}
