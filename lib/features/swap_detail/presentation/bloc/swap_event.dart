part of 'swap_bloc.dart';

abstract class SwapEvent extends Equatable {
  const SwapEvent();

  @override
  List<Object?> get props => [];
}

class GetSwapEvent extends SwapEvent {
  final String? swapId;

  const GetSwapEvent(
    this.swapId,
  );

  @override
  List<Object?> get props => [
        swapId,
      ];
}
