part of 'swap_history_bloc.dart';

abstract class SwapHistoryEvent extends Equatable {
  const SwapHistoryEvent();

  @override
  List<Object> get props => [];
}

class GetSwapHistoryEvent extends SwapHistoryEvent {
  final String userId;

  const GetSwapHistoryEvent(
    this.userId,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}

class GetNextSwapHistoryEvent extends SwapHistoryEvent {
  final String userId;

  const GetNextSwapHistoryEvent(
    this.userId,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}
