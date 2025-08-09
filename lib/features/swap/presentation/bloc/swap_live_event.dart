part of 'swap_live_bloc.dart';

abstract class SwapLiveEvent extends Equatable {
  const SwapLiveEvent();

  @override
  List<Object?> get props => [];
}

class GetSwapLiveEvent extends SwapLiveEvent {
  final String? userId;

  const GetSwapLiveEvent(
    this.userId,
  );

  @override
  List<Object?> get props => [
        userId,
      ];
}

class GetNextSwapLiveEvent extends SwapLiveEvent {
  final String? userId;

  const GetNextSwapLiveEvent(
    this.userId,
  );

  @override
  List<Object?> get props => [
        userId,
      ];
}
